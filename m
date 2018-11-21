From: "Matthew Pickering" <matthewtpickering@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kythe: Symlink executables into bin/ folder
Date: Wed, 21 Nov 2018 14:18:04 +0000
Message-ID: <50882.patch.33a2df6c3b0c@nixpkgs.nixlore.dev>
In-Reply-To: <50882@nixpkgs.nixlore.dev>
References: <50882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50882/commits/33a2df6c3b0c7d079624b0ab256c1e1cc91262b2
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/kythe/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/kythe/default.nix b/pkgs/development/tools/kythe/default.nix
index 6869a4a4d2c5..bd25a60f72c1 100644
--- a/pkgs/development/tools/kythe/default.nix
+++ b/pkgs/development/tools/kythe/default.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
     done
     cd ../
     cp -R ./ $out
+    ln -s $out/tools $out/bin
   '';
 
   meta = with stdenv.lib; {
