From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] remove unsed ruby-sqlite3 package
Date: Fri, 18 Mar 2016 19:12:54 +0000
Message-ID: <14027.patch.eccad06e23a1@nixpkgs.nixlore.dev>
In-Reply-To: <14027@nixpkgs.nixlore.dev>
References: <14027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14027/commits/eccad06e23a12bea201f1f540b56808b4ed71a12
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ruby-modules/sqlite3/default.nix           | 18 ------------------
 1 file changed, 18 deletions(-)
 delete mode 100644 pkgs/development/ruby-modules/sqlite3/default.nix

diff --git a/pkgs/development/ruby-modules/sqlite3/default.nix b/pkgs/development/ruby-modules/sqlite3/default.nix
deleted file mode 100644
index 33a8951921e7..000000000000
--- a/pkgs/development/ruby-modules/sqlite3/default.nix
+++ /dev/null
@@ -1,18 +0,0 @@
-{stdenv, fetchurl, ruby, sqlite}:
-
-stdenv.mkDerivation {
-  name = "ruby-sqlite3-1.2.4";
-  src = fetchurl {
-    url = http://rubyforge.org/frs/download.php/42055/sqlite3-ruby-1.2.4.tar.bz2; 
-    sha256 = "1mmhlrggzdsbhpmifv1iibrf4ch3ycm878pxil3x3xhf9l6vp0a7";
-  };
-  buildInputs = [ruby sqlite];
-  buildPhase = "true";
-  installPhase = ''
-    mkdir -p $out/lib
-    ruby setup.rb config --prefix=$out 
-    # --bindir $out/bin --libdir $out/lib
-    ruby setup.rb setup
-    ruby setup.rb install
-  '';
-}
