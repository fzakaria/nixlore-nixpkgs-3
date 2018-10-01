From: "Mateusz Wykurz" <wykurz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alacritty: 2018-08-30 -> 2018-09-29
Date: Mon, 01 Oct 2018 04:23:44 +0000
Message-ID: <47579.patch.69c67cd1c71e@nixpkgs.nixlore.dev>
In-Reply-To: <47579@nixpkgs.nixlore.dev>
References: <47579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47579/commits/69c67cd1c71ee26f0de8cf2c48d5544704fbf793
X-GitHub-Login: wykurz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix              |  5 +++++
 pkgs/applications/misc/alacritty/default.nix | 12 ++++++------
 2 files changed, 11 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7178c8c0a1e1..1232a4ff00d8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4533,6 +4533,11 @@
     github = "wucke13";
     name = "Wucke";
   };
+  wykurz = {
+    email = "wykurz@gmail.com";
+    github = "wykurz";
+    name = "Mateusz Wykurz";
+  };
   wyvie = {
     email = "elijahrum@gmail.com";
     github = "wyvie";
diff --git a/pkgs/applications/misc/alacritty/default.nix b/pkgs/applications/misc/alacritty/default.nix
index 4544ed1fba3b..c0695f4f37e9 100644
--- a/pkgs/applications/misc/alacritty/default.nix
+++ b/pkgs/applications/misc/alacritty/default.nix
@@ -51,18 +51,18 @@ let
   ];
 in buildRustPackage rec {
   name = "alacritty-unstable-${version}";
-  version = "2018-08-30";
+  version = "2018-09-29";
 
   # At the moment we cannot handle git dependencies in buildRustPackage.
   # This fork only replaces rust-fontconfig/libfontconfig with a git submodules.
   src = fetchgit {
-    url = https://github.com/Mic92/alacritty.git;
-    rev = "rev-${version}";
-    sha256 = "0izvg7dwwb763jc6gnmn47i5zrkxvmh3vssn6vzrrmqhd4j3msmf";
+    url = https://github.com/wykurz/alacritty.git;
+    rev = "067c760f2a0a32c7eee7ca2411a30b39c3a8c090";
+    sha256 = "1s0nnxx7k8xk7angpa0i9rlmpmf104vqhm9prxz1djz3nynz9l7b";
     fetchSubmodules = true;
   };
 
-  cargoSha256 = "1ijgkwv9ij4haig1h6n2b9xbhp5vahy9vp1sx72wxaaj9476msjx";
+  cargoSha256 = "1nf9d7lk4ddic1nqq5624sa9ibkrk9mqgf2rwkhd5hyz7a6c9aci";
 
   nativeBuildInputs = [
     cmake
@@ -118,6 +118,6 @@ in buildRustPackage rec {
     description = "GPU-accelerated terminal emulator";
     homepage = https://github.com/jwilm/alacritty;
     license = with licenses; [ asl20 ];
-    maintainers = with maintainers; [ mic92 ];
+    maintainers = with maintainers; [ mic92 wykurz ];
   };
 }
