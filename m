From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beadwork: fix tests on aarch64-linux
Date: Tue, 15 Dec 2026 19:50:42 +0000
Message-ID: <602925.patch.bf4f77334da3@nixpkgs.nixlore.dev>
In-Reply-To: <602925@nixpkgs.nixlore.dev>
References: <602925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602925/commits/bf4f77334da3e08f9fc8709ec3c9961b9c64f77f
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beadwork/fix-aarch64-tests.patch | 12 ++++++++++++
 pkgs/by-name/be/beadwork/package.nix             |  5 +++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/by-name/be/beadwork/fix-aarch64-tests.patch

diff --git a/pkgs/by-name/be/beadwork/fix-aarch64-tests.patch b/pkgs/by-name/be/beadwork/fix-aarch64-tests.patch
new file mode 100644
index 000000000000..17a6e3dc3d05
--- /dev/null
+++ b/pkgs/by-name/be/beadwork/fix-aarch64-tests.patch
@@ -0,0 +1,12 @@
+diff --git a/cmd/bw/upgrade_test.go b/cmd/bw/upgrade_test.go
+index 2e08f0c..9cc2920 100644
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
index 4ab4f1444691..c5595566b1c3 100644
--- a/pkgs/by-name/be/beadwork/package.nix
+++ b/pkgs/by-name/be/beadwork/package.nix
@@ -5,6 +5,7 @@
   gitMinimal,
   nix-update-script,
   versionCheckHook,
+  stdenv,
 }:
 
 buildGoModule (finalAttrs: {
@@ -20,6 +21,10 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-LjqZSI7F3C8GyNrPK/BwG9QTmNg89hFAvhUuBjmbHTU=";
 
+  patches = lib.optionals (stdenv.hostPlatform == "aarch64-linux") [
+    ./fix-aarch64-tests.patch
+  ];
+
   subPackages = [ "cmd/bw" ];
 
   nativeCheckInputs = [
