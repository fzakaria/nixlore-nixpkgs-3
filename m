From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mint: 0.5.0 -> 0.6.0
Date: Tue, 03 Dec 2019 16:01:57 +0000
Message-ID: <74921.patch.a707ab1a9fa6@nixpkgs.nixlore.dev>
In-Reply-To: <74921@nixpkgs.nixlore.dev>
References: <74921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74921/commits/a707ab1a9fa692046e63434acbfd8353a137a686
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/mint/default.nix | 16 ++++++++--------
 pkgs/development/compilers/mint/shards.nix  | 14 ++++++++++----
 2 files changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/compilers/mint/default.nix b/pkgs/development/compilers/mint/default.nix
index 5f72bd3649b1..db09906bb2a8 100644
--- a/pkgs/development/compilers/mint/default.nix
+++ b/pkgs/development/compilers/mint/default.nix
@@ -1,12 +1,13 @@
-{ lib, fetchFromGitHub, crystal, zlib, openssl_1_0_2, duktape, which, libyaml }:
+{ lib, fetchFromGitHub, crystal, openssl_1_0_2 }:
+
 crystal.buildCrystalPackage rec {
-  version = "0.5.0";
+  version = "0.6.0";
   pname = "mint";
   src = fetchFromGitHub {
     owner = "mint-lang";
     repo = "mint";
     rev = version;
-    sha256 = "0vxbx38c390rd2ysvbwgh89v2232sh5rbsp3nk9wzb70jybpslvl";
+    sha256 = "1fq2530m96wlxz2qlgvjjsiid6qygbmywiy203dlsr81czzpvkrh";
   };
 
   buildInputs = [ openssl_1_0_2 ];
@@ -17,11 +18,10 @@ crystal.buildCrystalPackage rec {
   shardsFile = ./shards.nix;
   crystalBinaries.mint.src = "src/mint.cr";
 
-  meta = {
+  meta = with lib; {
     description = "A refreshing language for the front-end web";
-    homepage = https://mint-lang.com/;
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ manveru ];
-    platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" ];
+    homepage = "https://mint-lang.com/";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ manveru ];
   };
 }
diff --git a/pkgs/development/compilers/mint/shards.nix b/pkgs/development/compilers/mint/shards.nix
index dc6866e3af3d..52f1885f3445 100644
--- a/pkgs/development/compilers/mint/shards.nix
+++ b/pkgs/development/compilers/mint/shards.nix
@@ -8,8 +8,8 @@
   ameba = {
     owner = "veelenga";
     repo = "ameba";
-    rev = "v0.9.1";
-    sha256 = "05q2ki9dpg23pllalv5p27f1m287kiicp97ziz0z7vv0vg1r8smj";
+    rev = "v0.10.0";
+    sha256 = "1yjxzwdhigsyjn0qp362jkj85qvg4dsyzal00pgr1srnh2xry912";
   };
   baked_file_system = {
     owner = "schovi";
@@ -26,8 +26,8 @@
   dotenv = {
     owner = "gdotdesign";
     repo = "cr-dotenv";
-    rev = "v0.2.0";
-    sha256 = "0zi2y1j2546xjhdzn7icmry0cjv82cx2cqmpgx5ml37c2pnb7kp7";
+    rev = "v0.3.0";
+    sha256 = "1fp6932vdjrxx68mnvxwdfm5kd9k1nbbq5j31k4s1ja7fpg7injp";
   };
   exception_page = {
     owner = "crystal-loot";
@@ -47,6 +47,12 @@
     rev = "v0.4.0";
     sha256 = "1w9ib6j4xhwxdxx58nzc06gw7ci7vga03vgj1z1bnklamb0b0l0k";
   };
+  markd = {
+    owner = "icyleaf";
+    repo = "markd";
+    rev = "v0.1.2";
+    sha256 = "0gns9cihmc5milwff5smia2qwvc3z50r0hn7z750li3cly0ddgh1";
+  };
   radix = {
     owner = "luislavena";
     repo = "radix";
