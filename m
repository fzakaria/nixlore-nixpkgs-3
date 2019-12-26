From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grex: init at 1.0.0
Date: Thu, 26 Dec 2019 15:41:42 +0000
Message-ID: <76539.patch.acf33a36fbc7@nixpkgs.nixlore.dev>
In-Reply-To: <76539@nixpkgs.nixlore.dev>
References: <76539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76539/commits/acf33a36fbc702997a6dc609e96e2600e84cc05e
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/grex/default.nix | 22 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/tools/text/grex/default.nix

diff --git a/pkgs/tools/text/grex/default.nix b/pkgs/tools/text/grex/default.nix
new file mode 100644
index 000000000000..d4d293b43fe3
--- /dev/null
+++ b/pkgs/tools/text/grex/default.nix
@@ -0,0 +1,22 @@
+{ lib, fetchFromGitHub, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "grex";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "pemistahl";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "02v5ra8qa75k00wg33xz072i1vi39yw8dmdbji84m57c3k7chfyf";
+  };
+
+  cargoSha256 = "1b53b4k8ni6iikj444f4612wb73vrkmfyxk7k4akhhhrr1kjvzhx";
+
+  meta = with lib; {
+    description = "Generate regular expressions from user-provided test cases";
+    homepage = "https://github.com/pemistahl/grex";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ filalex77 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ad721bb4a96..9317e7c1eb18 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3803,6 +3803,8 @@ in
     inherit (darwin.apple_sdk.frameworks) ApplicationServices;
   }).overrideAttrs(x: { configureFlags = x.configureFlags ++ ["--with-cgraph=no"];});
 
+  grex = callPackage ../tools/text/grex { };
+
   grin = callPackage ../tools/text/grin { };
 
   ripgrep = callPackage ../tools/text/ripgrep {
