From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/32] ocamlPackages.uring: enable structuredAttrs, fix version in src
Date: Sat, 19 Dec 2026 22:52:38 +0000
Message-ID: <604836.patch.88d9570fb249@nixpkgs.nixlore.dev>
In-Reply-To: <604836@nixpkgs.nixlore.dev>
References: <604836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604836/commits/88d9570fb2496599f7a66be32663eac587974b68
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219225238.xUnNazU85tL9oNmgFkXDD3d1RcYmaqv9_J95sDLcDng@z>

---
 pkgs/development/ocaml-modules/uring/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/uring/default.nix b/pkgs/development/ocaml-modules/uring/default.nix
index 3e700c24c7c5..b3a0c689d87c 100644
--- a/pkgs/development/ocaml-modules/uring/default.nix
+++ b/pkgs/development/ocaml-modules/uring/default.nix
@@ -48,7 +48,7 @@ buildDunePackage (finalAttrs: {
   inherit (param) minimalOCamlVersion;
 
   src = fetchurl {
-    url = "https://github.com/ocaml-multicore/ocaml-uring/releases/download/v${finalAttrs.version}/uring-${version}.tbz";
+    url = "https://github.com/ocaml-multicore/ocaml-uring/releases/download/v${finalAttrs.version}/uring-${finalAttrs.version}.tbz";
     inherit (param) hash;
   };
 
@@ -80,6 +80,8 @@ buildDunePackage (finalAttrs: {
 
   dontStrip = true;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/ocaml-multicore/ocaml-uring";
     changelog = "https://raw.githubusercontent.com/ocaml-multicore/ocaml-uring/v${finalAttrs.version}/CHANGES.md";
