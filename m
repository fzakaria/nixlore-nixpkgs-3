From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oh-my-agentic-coder: init at 0.17.0
Date: Sun, 06 Dec 2026 08:48:46 +0000
Message-ID: <598254.patch.a4468905d1c8@nixpkgs.nixlore.dev>
In-Reply-To: <598254@nixpkgs.nixlore.dev>
References: <598254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598254/commits/a4468905d1c8d26d075f5252cc5093bbcb3d3746
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../oh-my-agentic-coder/allow-nix-store.patch | 16 ++++
 .../oh/oh-my-agentic-coder/package.nix        | 92 +++++++++++++++++++
 2 files changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/oh/oh-my-agentic-coder/allow-nix-store.patch
 create mode 100644 pkgs/by-name/oh/oh-my-agentic-coder/package.nix

diff --git a/pkgs/by-name/oh/oh-my-agentic-coder/allow-nix-store.patch b/pkgs/by-name/oh/oh-my-agentic-coder/allow-nix-store.patch
new file mode 100644
index 000000000000..c6ca21db88f3
--- /dev/null
+++ b/pkgs/by-name/oh/oh-my-agentic-coder/allow-nix-store.patch
@@ -0,0 +1,16 @@
+diff --git a/internal/cli/session_reader.go b/internal/cli/session_reader.go
+index 12abdd96..a8253d0f 100644
+--- a/internal/cli/session_reader.go
++++ b/internal/cli/session_reader.go
+@@ -172,9 +172,9 @@ func strictlyInside(root, path string) bool {
+ // libraries from.
+ func readerLibraryPaths() []string {
+ 	if runtime.GOOS == "darwin" {
+-		return []string{"/usr/lib", "/System"}
++		return []string{"/usr/lib", "/System", "/nix/store"}
+ 	}
+-	return []string{"/usr", "/lib", "/lib64"}
++	return []string{"/usr", "/lib", "/lib64", "/nix/store"}
+ }
+ 
+ // runOpenCodeReader is the confined side of readOpenCode: it prints the
diff --git a/pkgs/by-name/oh/oh-my-agentic-coder/package.nix b/pkgs/by-name/oh/oh-my-agentic-coder/package.nix
new file mode 100644
index 000000000000..18711c5a99cf
--- /dev/null
+++ b/pkgs/by-name/oh/oh-my-agentic-coder/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  fetchFromGitHub,
+  bubblewrap,
+  buildGoModule,
+  kdePackages,
+  libnotify,
+  makeWrapper,
+  nix-update-script,
+  zenity,
+
+  # The sandbox disallows all UDP networking without an option to allow it.
+  # Set this option to true to allow UDP unconditionally.
+  allowUDP ? false,
+  withKdialog ? false,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "oh-my-agentic-coder";
+  version = "0.17.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "TNG";
+    repo = "oh-my-agentic-coder";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zPFQPYTz/tNOwviuMxsLcMxpXzpNtzFcI9nBK0s2o5c=";
+  };
+
+  vendorHash = "sha256-n9hakGXsebo0Wo4FZGsMMKVTuCFE3r8XbcMjKvqHkY0=";
+
+  patches = [
+    ./allow-nix-store.patch
+  ];
+
+  # By default the sandbox allows /bin, /sbin, etc.
+  # For Nix it makes sense to allow reading the store directory.
+  # For NixOS allowing /run/current-system is also useful.
+  postPatch = ''
+    substituteInPlace internal/sandboxprofile/baseline.go \
+      --replace-fail 'Read: []string{' 'Read: []string{ "${builtins.storeDir}", "/run/current-system", '
+  ''
+  + lib.optionalString allowUDP ''
+    substituteInPlace internal/sandboxrun/stage2_linux.go \
+      --replace-fail 'if err := applyDatagramSeccomp(); err != nil {' 'if err := 0; false {';
+  '';
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  # checks require network and at least these binaries:
+  # coreutils curl git jq python3
+  doCheck = false;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X"
+    "main.Version=${finalAttrs.version}"
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/omac \
+      --prefix PATH : "${
+        lib.makeBinPath (
+          [
+            bubblewrap
+            libnotify
+          ]
+          ++ lib.optionals withKdialog [
+            kdePackages.kdialog
+          ]
+          ++ lib.optionals (!withKdialog) [
+            zenity
+          ]
+        )
+      }"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Harness-agnostic coding agent sandbox built on seatbelt/bubblewrap/landlock";
+    homepage = "https://github.com/TNG/oh-my-agentic-coder";
+    changelog = "https://github.com/TNG/oh-my-agentic-coder/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fliegendewurst ];
+    mainProgram = "omac";
+  };
+})
