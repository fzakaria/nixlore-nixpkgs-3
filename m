From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beadwork: fix tests on aarch64-linux
Date: Tue, 15 Dec 2026 19:50:42 +0000
Message-ID: <602925.patch.c4401c7575e8@nixpkgs.nixlore.dev>
In-Reply-To: <602925@nixpkgs.nixlore.dev>
References: <602925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602925/commits/c4401c7575e8b2cb900f395858d5fb292256abd6
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../be/beadwork/fix-aarch64-linux-tests.patch | 21 +++++++++++++++++
 pkgs/by-name/be/beadwork/package.nix          | 23 ++++++++++++-------
 2 files changed, 36 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/be/beadwork/fix-aarch64-linux-tests.patch

diff --git a/pkgs/by-name/be/beadwork/fix-aarch64-linux-tests.patch b/pkgs/by-name/be/beadwork/fix-aarch64-linux-tests.patch
new file mode 100644
index 000000000000..06a3bc6a24f2
--- /dev/null
+++ b/pkgs/by-name/be/beadwork/fix-aarch64-linux-tests.patch
@@ -0,0 +1,21 @@
+From d018fa5b5d1a8220aa02224080174aa127214cf4 Mon Sep 17 00:00:00 2001
+From: poz <poz@poz.pet>
+Date: Tue, 15 Dec 2026 23:09:29 +0100
+Subject: [PATCH] add aarch64-linux asset to tests
+
+---
+ cmd/bw/upgrade_test.go | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/cmd/bw/upgrade_test.go b/cmd/bw/upgrade_test.go
+index 2e08f0c1..9cc29202 100644
+--- a/cmd/bw/upgrade_test.go
++++ b/cmd/bw/upgrade_test.go
+@@ -60,6 +60,7 @@ func TestFindAsset(t *testing.T) {
+ 		TagName: "v1.0.0",
+ 		Assets: []ghAsset{
+ 			{Name: "beadwork_1.0.0_linux_amd64.tar.gz", URL: "https://example.com/linux_amd64.tar.gz"},
++			{Name: "beadwork_1.0.0_linux_arm64.tar.gz", URL: "https://example.com/linux_arm64.tar.gz"},
+ 			{Name: "beadwork_1.0.0_darwin_arm64.tar.gz", URL: "https://example.com/darwin_arm64.tar.gz"},
+ 			{Name: "beadwork_1.0.0_windows_amd64.zip", URL: "https://example.com/windows_amd64.zip"},
+ 		},
diff --git a/pkgs/by-name/be/beadwork/package.nix b/pkgs/by-name/be/beadwork/package.nix
index 4ab4f1444691..03cb4c6a4b83 100644
--- a/pkgs/by-name/be/beadwork/package.nix
+++ b/pkgs/by-name/be/beadwork/package.nix
@@ -5,33 +5,41 @@
   gitMinimal,
   nix-update-script,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "beadwork";
   version = "0.13.3";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "jallum";
     repo = "beadwork";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-OtjWkdYtTDNmjfSWAUg0cFJ7B7pnH8lk0S+g42JvHbA=";
   };
 
   vendorHash = "sha256-LjqZSI7F3C8GyNrPK/BwG9QTmNg89hFAvhUuBjmbHTU=";
 
+  patches = [
+    # TestFindAsset's fake release has no linux_arm64 asset
+    # https://github.com/jallum/beadwork/pull/155
+    ./fix-aarch64-linux-tests.patch
+  ];
+
   subPackages = [ "cmd/bw" ];
 
   nativeCheckInputs = [
     gitMinimal
-    versionCheckHook
+    writableTmpDirAsHomeHook
   ];
 
-  doCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
   preCheck = ''
-    export HOME="$TMPDIR"
     git config --global user.email "test@test.com"
     git config --global user.name "Test"
     git config --global init.defaultBranch main
@@ -39,13 +47,12 @@ buildGoModule (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     description = "Git-native work management for AI coding agents";
     homepage = "https://github.com/jallum/beadwork";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     mainProgram = "bw";
     maintainers = with lib.maintainers; [ munksgaard ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
-
-  __structuredAttrs = true;
 })
