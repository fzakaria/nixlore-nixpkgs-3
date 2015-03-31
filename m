From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add propagatedBuildInputs
Date: Tue, 31 Mar 2015 13:37:55 +0000
Message-ID: <7107.patch.65b4013194b9@nixpkgs.nixlore.dev>
In-Reply-To: <7107@nixpkgs.nixlore.dev>
References: <7107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7107/commits/65b4013194b99c60f26fdaee6d7d26050d30f06f
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/global/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/misc/global/default.nix b/pkgs/development/tools/misc/global/default.nix
index 86856ab8d596..fe119b266b55 100644
--- a/pkgs/development/tools/misc/global/default.nix
+++ b/pkgs/development/tools/misc/global/default.nix
@@ -9,6 +9,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ libtool ncurses ];
+  propagatedBuildInputs = [ libtool ncurses pythonPackages.pygments ];
 
   configurePhase =
     '' ./configure --prefix="$out" --disable-static ''
