From: "Jethro Kuan" <jethrokuan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] update to use original repo
Date: Mon, 10 Sep 2018 09:31:32 +0000
Message-ID: <46471.patch.162a176d34bf@nixpkgs.nixlore.dev>
In-Reply-To: <46471@nixpkgs.nixlore.dev>
References: <46471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46471/commits/162a176d34bf828985d442462732ebe3f7d6e0f3
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/et-book/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/data/fonts/et-book/default.nix b/pkgs/data/fonts/et-book/default.nix
index 79f2a2e66ca7..cbbc75f32855 100644
--- a/pkgs/data/fonts/et-book/default.nix
+++ b/pkgs/data/fonts/et-book/default.nix
@@ -1,16 +1,16 @@
 { stdenv, fetchFromGitHub }:
 
 fetchFromGitHub rec {
-  rev = "1.0";
-  name = "et-book-${rev}";
-  owner = "jethrokuan";
+  rev = "7e8f02dadcc23ba42b491b39e5bdf16e7b383031";
+  name = "et-book-${builtins.substring 0 6 rev}";
+  owner = "edwardtufte";
   repo = "et-book";
   sha256 = "1bfb1l8k7fzgk2l8cikiyfn5x9m0fiwrnsbc1483p8w3qp58s5n2";
 
   postFetch = ''
     tar -xzf $downloadedFile
     mkdir -p $out/share/fonts/truetype
-    cp -t $out/share/fonts/truetype ${name}/*.ttf
+    cp -t $out/share/fonts/truetype et-book-${rev}/source/4-ttf/*.ttf
   '';
 
   meta = with stdenv.lib; {
