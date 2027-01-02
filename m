From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.spx: link against zlib
Date: Sat, 02 Jan 2027 07:02:34 +0000
Message-ID: <610463.patch.382edbe0833e@nixpkgs.nixlore.dev>
In-Reply-To: <610463@nixpkgs.nixlore.dev>
References: <610463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610463/commits/382edbe0833e81ef4d2d0b9375605bd62ee246f4
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/spx/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/php-packages/spx/default.nix b/pkgs/development/php-packages/spx/default.nix
index aa073a86c688..6f9d7152af98 100644
--- a/pkgs/development/php-packages/spx/default.nix
+++ b/pkgs/development/php-packages/spx/default.nix
@@ -17,11 +17,15 @@ buildPecl (finalAttrs: {
     hash = "sha256-P53g/o4i+QETWdErZaGA3AREvnr8kL9h0B1BMQlKdFA=";
   };
 
+  buildInputs = [ zlib ];
+
   configureFlags = [
     "--with-zlib-dir=${zlib.dev}"
     "--with-spx-assets-dir=${placeholder "out"}/share/misc/php-spx/assets/"
   ];
 
+  env.SPX_SHARED_LIBADD = "-lz";
+
   meta = {
     broken = lib.versionAtLeast php.version "8.6";
     changelog = "https://github.com/NoiseByNorthwest/php-spx/releases/tag/v${finalAttrs.version}";
