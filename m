From: "Sergei Dolgov" <dolgovs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coursier: use the older hash format
Date: Tue, 05 Mar 2019 21:56:47 +0000
Message-ID: <56914.patch.ec7c5ec43461@nixpkgs.nixlore.dev>
In-Reply-To: <56914@nixpkgs.nixlore.dev>
References: <56914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56914/commits/ec7c5ec43461e3d2ed69a9faaae2235d243d3202
X-GitHub-Login: mebubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

grahamcofborg-eval is not happy with the new one.

Obtained via

$ curl -LO https://github.com/coursier/coursier/releases/download/v1.1.0-M13/coursier
$ nix-hash --type sha256 --base32 coursier
---
 pkgs/development/tools/coursier/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/coursier/default.nix b/pkgs/development/tools/coursier/default.nix
index 5e7418472916..167b0756ef4e 100644
--- a/pkgs/development/tools/coursier/default.nix
+++ b/pkgs/development/tools/coursier/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/coursier/coursier/releases/download/v${version}/coursier";
-    sha256 = "sha256-ujskTE4HNqRkEL/I30ogQQJ7MslRBZCO+Tv2naTzX4w=";
+    sha256 = "0szqgxf22nmqflpmj0inpcjyqmffpd4vrmgv186b85g15i7504mm";
   };
 
   nativeBuildInputs = [ makeWrapper ];
