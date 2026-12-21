From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] apacheHttpdPackages.mod_mbtiles: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:31:26 +0000
Message-ID: <605539.patch.a5eea1fb429a@nixpkgs.nixlore.dev>
In-Reply-To: <605539@nixpkgs.nixlore.dev>
References: <605539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605539/commits/a5eea1fb429a666ce76fa27ee100e14a990cd000
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/servers/http/apache-modules/mod_mbtiles/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/http/apache-modules/mod_mbtiles/default.nix b/pkgs/servers/http/apache-modules/mod_mbtiles/default.nix
index c18e5021a0dd..9b4750910510 100644
--- a/pkgs/servers/http/apache-modules/mod_mbtiles/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_mbtiles/default.nix
@@ -17,10 +17,14 @@ stdenv.mkDerivation {
     hash = "sha256-wOoLSNLgh0YXHUFn7WfUkQXpyWsgCrVZlMg55rvi9q4=";
   };
 
+  # apxs runs at build time, the module compiles against the httpd headers
+  nativeBuildInputs = [ apacheHttpd ];
   buildInputs = [
     apacheHttpd
     sqlite
   ];
+  strictDeps = true;
+  __structuredAttrs = true;
 
   buildPhase = ''
     apxs -lsqlite3 -ca mod_mbtiles.c
