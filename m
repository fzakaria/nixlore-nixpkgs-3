From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] toolbox: 0.2 -> 0.4
Date: Mon, 11 Aug 2025 13:59:22 +0000
Message-ID: <432812.patch.ad60136e5070@nixpkgs.nixlore.dev>
In-Reply-To: <432812@nixpkgs.nixlore.dev>
References: <432812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432812/commits/ad60136e50706c7b0a7be769d0217a711bbdae8a
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update glibc.patch for current create.go (usrMountArg removed upstream).

The static completion/bash/toolbox file no longer exists upstream;
generate bash/fish/zsh completions with the built binary instead.

0.1+ needs shadow/subid.h at build time and dlopens libsubid at
runtime: add shadow to buildInputs and patch the dlopen path to the
Nix store path, otherwise it cannot be found on NixOS.

Upstream links with -z,lazy due to the incomplete NVIDIA NVML stub
(see src/go-build-wrapper); with -z,now the binary fails with
undefined NVML symbols.

Also patch cmd init() to not exit when /sys/fs/cgroup is unavailable
for the completion command and unit tests (e.g. in the Nix sandbox),
mirroring existing completion special-cases in preRun/migrate.
---
 .../to/toolbox/fix-cmd-init-cgroup.patch      | 20 ++++++++++++
 pkgs/by-name/to/toolbox/glibc.patch           |  5 ++-
 pkgs/by-name/to/toolbox/package.nix           | 32 +++++++++++++++----
 3 files changed, 48 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/to/toolbox/fix-cmd-init-cgroup.patch

diff --git a/pkgs/by-name/to/toolbox/fix-cmd-init-cgroup.patch b/pkgs/by-name/to/toolbox/fix-cmd-init-cgroup.patch
new file mode 100644
index 000000000000..e677a1087db0
--- /dev/null
+++ b/pkgs/by-name/to/toolbox/fix-cmd-init-cgroup.patch
@@ -0,0 +1,20 @@
+diff --git a/src/cmd/root.go b/src/cmd/root.go
+--- a/src/cmd/root.go
++++ b/src/cmd/root.go
+@@ -349,7 +349,15 @@ func setUpGlobals() error {
+ 	if !utils.IsInsideContainer() {
+ 		cgroupsVersion, err = utils.GetCgroupsVersion()
+ 		if err != nil {
+-			return fmt.Errorf("failed to get the cgroups version: %w", err)
++			// Completion generation and unit tests do not need a
++			// cgroups mount (e.g. in a build sandbox where
++			// /sys/fs/cgroup is unavailable); assume v2 there.
++			isCompletion := len(os.Args) > 1 && os.Args[1] == "completion"
++			isTest := strings.HasSuffix(os.Args[0], ".test")
++			if !isCompletion && !isTest {
++				return fmt.Errorf("failed to get the cgroups version: %w", err)
++			}
++			cgroupsVersion = 2
+ 		}
+ 	}
+ 
diff --git a/pkgs/by-name/to/toolbox/glibc.patch b/pkgs/by-name/to/toolbox/glibc.patch
index 1055dc965a0b..57c70b5f36c1 100644
--- a/pkgs/by-name/to/toolbox/glibc.patch
+++ b/pkgs/by-name/to/toolbox/glibc.patch
@@ -1,10 +1,9 @@
 diff --git a/src/cmd/create.go b/src/cmd/create.go
-index 74e90b1..113ef80 100644
 --- a/src/cmd/create.go
 +++ b/src/cmd/create.go
-@@ -423,6 +425,7 @@ func createContainer(container, image, release string, showCommandToEnter bool)
+@@ -464,6 +464,7 @@ func createContainer(container, image, release, authFile string, showCommandToEn
+ 		"--volume", homeDirMountArg,
  		"--volume", toolboxPathMountArg,
- 		"--volume", usrMountArg,
  		"--volume", runtimeDirectoryMountArg,
 +		"--volume", "@glibc@:@glibc@:ro",
  	}...)
diff --git a/pkgs/by-name/to/toolbox/package.nix b/pkgs/by-name/to/toolbox/package.nix
index 0de2130901be..d486990f1ec7 100644
--- a/pkgs/by-name/to/toolbox/package.nix
+++ b/pkgs/by-name/to/toolbox/package.nix
@@ -5,25 +5,34 @@
   glibc,
   go-md2man,
   installShellFiles,
+  shadow,
+  stdenv,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "toolbox";
-  version = "0.2";
+  version = "0.4";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "toolbox";
     rev = finalAttrs.version;
-    hash = "sha256-0RSnCZQP0KzsrX5L7I8kwCxqTICbpixByQOdq3+pYPY=";
+    hash = "sha256-qUsmytbKY1vUzJvQ9lm148jU1ZvDCXcFHwNPkZ/Ri7k=";
   };
 
-  patches = [ ./glibc.patch ];
+  patches = [
+    ./glibc.patch
+    ./fix-cmd-init-cgroup.patch
+  ];
+
+  vendorHash = "sha256-VaHqSUJenRMJYDsRTH2FDW8Hi4Fsgnp0IyfCHwhGDwc=";
 
-  vendorHash = "sha256-q7CN9uNxGMNggMyuDmAchQBSOMH+cxiO11qU6W5p3C8=";
+  buildInputs = [ shadow ];
 
   postPatch = ''
     substituteInPlace src/cmd/create.go --subst-var-by glibc ${glibc}
+    substituteInPlace src/pkg/utils/libsubid-wrappers.c \
+      --replace-fail '"libsubid.so." TOOLBOX_STRINGIZE (SUBID_ABI_VERSION)' '"${shadow}/lib/libsubid.so." TOOLBOX_STRINGIZE (SUBID_ABI_VERSION)'
   '';
 
   modRoot = "src";
@@ -34,6 +43,9 @@ buildGoModule (finalAttrs: {
   ];
 
   ldflags = [
+    # Required with the incomplete NVML stub library (upstream uses -z,lazy
+    # in src/go-build-wrapper, -z,now fails with undefined NVML symbols).
+    "-extldflags=-Wl,-z,lazy"
     "-s"
     "-w"
     "-X github.com/containers/toolbox/pkg/version.currentVersion=${finalAttrs.version}"
@@ -47,9 +59,17 @@ buildGoModule (finalAttrs: {
       go-md2man -in $d -out ''${d%.md}
     done
     installManPage doc/*.[1-9]
-    installShellCompletion --bash completion/bash/toolbox
     install profile.d/toolbox.sh -Dt $out/share/profile.d
-  '';
+  ''
+  +
+    lib.optionalString
+      (stdenv.hostPlatform.isLinux && stdenv.buildPlatform.canExecute stdenv.hostPlatform)
+      ''
+        installShellCompletion --cmd toolbox \
+          --bash <($out/bin/toolbox completion bash) \
+          --fish <($out/bin/toolbox completion fish) \
+          --zsh <($out/bin/toolbox completion zsh)
+      '';
 
   meta = {
     homepage = "https://containertoolbx.org";
