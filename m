From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] toolbox: 0.0.99.3 -> 0.4
Date: Mon, 11 Aug 2025 13:59:21 +0000
Message-ID: <432812.patch.1783f0c63e62@nixpkgs.nixlore.dev>
In-Reply-To: <432812@nixpkgs.nixlore.dev>
References: <432812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432812/commits/1783f0c63e625b65a1f95f23b20c281a458cc300
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/containers/toolbox/releases/tag/0.4
Assisted-by: OpenCode (Muse Ember 1.1 Free)
---
 .../to/toolbox/fix-cmd-init-cgroup.patch      | 20 +++++++++++
 pkgs/by-name/to/toolbox/glibc.patch           |  5 ++-
 pkgs/by-name/to/toolbox/package.nix           | 34 +++++++++++++++----
 3 files changed, 50 insertions(+), 9 deletions(-)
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
index 76841065be3e..0960c42b4a37 100644
--- a/pkgs/by-name/to/toolbox/package.nix
+++ b/pkgs/by-name/to/toolbox/package.nix
@@ -5,25 +5,36 @@
   glibc,
   go-md2man,
   installShellFiles,
+  shadow,
+  stdenv,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "toolbox";
-  version = "0.0.99.3";
+  version = "0.4";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "toolbox";
     rev = finalAttrs.version;
-    hash = "sha256-9HiWgEtaMypLOwXJ6Xg3grLSZOQ4NInZtcvLPV51YO8=";
+    hash = "sha256-qUsmytbKY1vUzJvQ9lm148jU1ZvDCXcFHwNPkZ/Ri7k=";
   };
 
-  patches = [ ./glibc.patch ];
+  patches = [
+    ./glibc.patch
+    ./fix-cmd-init-cgroup.patch
+  ];
+
+  vendorHash = "sha256-VaHqSUJenRMJYDsRTH2FDW8Hi4Fsgnp0IyfCHwhGDwc=";
 
-  vendorHash = "sha256-k79TcC9voQROpJnyZ0RsqxJnBT83W5Z+D+D3HnuQGsI=";
+  # shadow provides shadow/subid.h (needed since 0.1); libsubid is dlopened
+  # at runtime via the store path patched in postPatch below.
+  buildInputs = [ shadow ];
 
   postPatch = ''
     substituteInPlace src/cmd/create.go --subst-var-by glibc ${glibc}
+    substituteInPlace src/pkg/utils/libsubid-wrappers.c \
+      --replace-fail '"libsubid.so." TOOLBOX_STRINGIZE (SUBID_ABI_VERSION)' '"${shadow}/lib/libsubid.so." TOOLBOX_STRINGIZE (SUBID_ABI_VERSION)'
   '';
 
   modRoot = "src";
@@ -34,6 +45,9 @@ buildGoModule (finalAttrs: {
   ];
 
   ldflags = [
+    # Required with the incomplete NVML stub library (upstream uses -z,lazy
+    # in src/go-build-wrapper, -z,now fails with undefined NVML symbols).
+    "-extldflags=-Wl,-z,lazy"
     "-s"
     "-w"
     "-X github.com/containers/toolbox/pkg/version.currentVersion=${finalAttrs.version}"
@@ -47,9 +61,17 @@ buildGoModule (finalAttrs: {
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
