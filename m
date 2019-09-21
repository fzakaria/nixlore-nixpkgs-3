From: "Riley Inman" <rileyminman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] iosevka: Declare version in mkDerivation
Date: Sat, 21 Sep 2019 17:05:32 +0000
Message-ID: <69219.patch.0ef7d0d90874@nixpkgs.nixlore.dev>
In-Reply-To: <69219@nixpkgs.nixlore.dev>
References: <69219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69219/commits/0ef7d0d90874ae61ae64c5184bb08c76ec6449a0
X-GitHub-Login: rileyinman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/iosevka/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
index 9903cf72884b..0d0f76a943b7 100644
--- a/pkgs/data/fonts/iosevka/default.nix
+++ b/pkgs/data/fonts/iosevka/default.nix
@@ -24,9 +24,9 @@ stdenv.mkDerivation rec {
     then "iosevka-${set}"
     else "iosevka";
 
-  inherit (src) version;
+  version = "2.3.0";
 
-  src = nodePackages."iosevka-https://github.com/be5invis/Iosevka/archive/v2.3.0.tar.gz";
+  src = nodePackages."iosevka-https://github.com/be5invis/Iosevka/archive/v${version}.tar.gz";
   sourceRoot = "${src.name}/lib/node_modules/iosevka";
 
   nativeBuildInputs = [
