From: "DeltaCalcium" <git@deltacalcium.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostfolio: add APP_VERSION to wrapper
Date: Wed, 30 Dec 2026 17:07:09 +0000
Message-ID: <609504.patch.e8eced19da6b@nixpkgs.nixlore.dev>
In-Reply-To: <609504@nixpkgs.nixlore.dev>
References: <609504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609504/commits/e8eced19da6bd7ccb2bbdcdc70edc675175782e5
X-GitHub-Login: DeltaCalcium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghostfolio/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gh/ghostfolio/package.nix b/pkgs/by-name/gh/ghostfolio/package.nix
index f28d20c7182a..0bd9c8063a6d 100644
--- a/pkgs/by-name/gh/ghostfolio/package.nix
+++ b/pkgs/by-name/gh/ghostfolio/package.nix
@@ -87,6 +87,7 @@ buildNpmPackage (finalAttrs: {
           PRISMA_QUERY_ENGINE_LIBRARY = "${prisma-engines_7}/lib/libquery_engine.node";
           PRISMA_INTROSPECTION_ENGINE_BINARY = lib.getExe' prisma-engines_7 "introspection-engine";
           PRISMA_FMT_BINARY = lib.getExe' prisma-engines_7 "prisma-fmt";
+          APP_VERSION = finalAttrs.version;
         }
       )}
 
