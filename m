From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pounce: add NixOS test to passthru
Date: Tue, 29 Dec 2026 12:05:27 +0000
Message-ID: <608903.patch.474b0d349438@nixpkgs.nixlore.dev>
In-Reply-To: <608903@nixpkgs.nixlore.dev>
References: <608903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608903/commits/474b0d34943874c182e76053bc275cf450d7acdf
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/po/pounce/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/po/pounce/package.nix b/pkgs/by-name/po/pounce/package.nix
index a75a20d04953..e0f96d43b675 100644
--- a/pkgs/by-name/po/pounce/package.nix
+++ b/pkgs/by-name/po/pounce/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   libretls,
+  nixosTests,
   openssl,
   fetchzip,
   pkg-config,
@@ -39,6 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
     "PREFIX=$(out)"
   ];
 
+  passthru.tests = {
+    nixos = nixosTests.pounce;
+  };
+
   meta = {
     homepage = "https://code.causal.agency/june/pounce";
     description = "Simple multi-client TLS-only IRC bouncer";
