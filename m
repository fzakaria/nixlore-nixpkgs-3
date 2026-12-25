From: "Saurabh" <jhanjeesaurabh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] bifrost: build from the published module graph
Date: Fri, 25 Dec 2026 16:22:10 +0000
Message-ID: <607281.patch.c7f4e269fe6c@nixpkgs.nixlore.dev>
In-Reply-To: <607281@nixpkgs.nixlore.dev>
References: <607281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607281/commits/c7f4e269fe6c27de6b2866ec19057feff424da09
X-GitHub-Login: Shrub24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi-Bolt (Claude Opus 5.5)
---
 pkgs/by-name/bi/bifrost/package.nix | 38 +++++------------------------
 1 file changed, 6 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/bi/bifrost/package.nix b/pkgs/by-name/bi/bifrost/package.nix
index dedfe54670fb..555bc3413f8b 100644
--- a/pkgs/by-name/bi/bifrost/package.nix
+++ b/pkgs/by-name/bi/bifrost/package.nix
@@ -3,8 +3,6 @@
   buildGo127Module,
   buildNpmPackage,
   fetchFromGitHub,
-  pkg-config,
-  sqlite,
   nix-update-script,
   nixosTests,
 }:
@@ -46,40 +44,16 @@ buildGo127Module (finalAttrs: {
 
   modRoot = "transports";
   subPackages = [ "bifrost-http" ];
-  vendorHash = "sha256-g5gaow/qIONa9/KL9g2kWB1D0jso/hlF5uC2/YEkNAw=";
+  vendorHash = "sha256-R14F3EEz1YMZy/DEH/oQIFsM9HTKyixCBmtPDwA3FWM=";
 
   doCheck = false;
 
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ sqlite ];
-
+  # go-sqlite3 compiles its bundled SQLite amalgamation.
   env.CGO_ENABLED = "1";
 
-  # The `transports` module references sibling modules via `replace` directives
-  # that point at relative paths inside the workspace. Re-declare them here so
-  # buildGoModule resolves them from the unpacked source tree.
-  postPatch = ''
-    cat >> transports/go.mod <<'EOF'
-
-    replace github.com/maximhq/bifrost/core => ../core
-    replace github.com/maximhq/bifrost/framework => ../framework
-    replace github.com/maximhq/bifrost/plugins/compat => ../plugins/compat
-    replace github.com/maximhq/bifrost/plugins/governance => ../plugins/governance
-    replace github.com/maximhq/bifrost/plugins/logging => ../plugins/logging
-    replace github.com/maximhq/bifrost/plugins/maxim => ../plugins/maxim
-    replace github.com/maximhq/bifrost/plugins/mocker => ../plugins/mocker
-    replace github.com/maximhq/bifrost/plugins/modelcatalogresolver => ../plugins/modelcatalogresolver
-    replace github.com/maximhq/bifrost/plugins/otel => ../plugins/otel
-    replace github.com/maximhq/bifrost/plugins/prompts => ../plugins/prompts
-    replace github.com/maximhq/bifrost/plugins/routing => ../plugins/routing
-    replace github.com/maximhq/bifrost/plugins/semanticcache => ../plugins/semanticcache
-    replace github.com/maximhq/bifrost/plugins/telemetry => ../plugins/telemetry
-    EOF
-  '';
-
-  # `goModules` inherits `postPatch` on its own, but also `preBuild`, which the
-  # module fetcher has no use for: it would pull the whole UI into the fetcher
-  # and rebuild it on every UI change.
+  # `goModules` inherits `preBuild`, which the module fetcher has no use for:
+  # it would pull the whole UI into the fetcher and rebuild it on every UI
+  # change.
   overrideModAttrs = _: _: {
     preBuild = "";
   };
@@ -94,7 +68,7 @@ buildGo127Module (finalAttrs: {
   ldflags = [
     "-s"
     "-w"
-    "-X main.Version=${version}"
+    "-X main.Version=v${version}"
   ];
 
   passthru = {
