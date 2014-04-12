From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Do not restrict socat to only building on Linux
Date: Sat, 12 Apr 2014 16:38:22 +0000
Message-ID: <2224.patch.610a4e666e2d@nixpkgs.nixlore.dev>
In-Reply-To: <2224@nixpkgs.nixlore.dev>
References: <2224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2224/commits/610a4e666e2d7cd6d51fcfb2562d0d658baa357b
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds just fine on darwin as well.
---
 pkgs/tools/networking/socat/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/networking/socat/default.nix b/pkgs/tools/networking/socat/default.nix
index 7da82796b1cf..7087250a639e 100644
--- a/pkgs/tools/networking/socat/default.nix
+++ b/pkgs/tools/networking/socat/default.nix
@@ -14,7 +14,6 @@ stdenv.mkDerivation rec {
     description = "A utility for bidirectional data transfer between two independent data channels";
     homepage = http://www.dest-unreach.org/socat/;
     repositories.git = git://repo.or.cz/socat.git;
-    platforms = stdenv.lib.platforms.linux;
     license = stdenv.lib.licenses.gpl2;
     maintainers = stdenv.lib.maintainers.eelco;
   };
