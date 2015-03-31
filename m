From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove unnecessary entries in propagatedBuildInputs
Date: Tue, 31 Mar 2015 13:37:56 +0000
Message-ID: <7107.patch.227ebdc7cb56@nixpkgs.nixlore.dev>
In-Reply-To: <7107@nixpkgs.nixlore.dev>
References: <7107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7107/commits/227ebdc7cb5639398f632f042bdedbcdd7e31615
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/global/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/global/default.nix b/pkgs/development/tools/misc/global/default.nix
index fe119b266b55..b1e43597a275 100644
--- a/pkgs/development/tools/misc/global/default.nix
+++ b/pkgs/development/tools/misc/global/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ libtool ncurses ];
-  propagatedBuildInputs = [ libtool ncurses pythonPackages.pygments ];
+  propagatedBuildInputs = [ pythonPackages.pygments ];
 
   configurePhase =
     '' ./configure --prefix="$out" --disable-static ''
