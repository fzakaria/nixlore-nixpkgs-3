From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.cement: fix build
Date: Thu, 31 Dec 2026 14:55:53 +0000
Message-ID: <609852.patch.59d4ecf163fa@nixpkgs.nixlore.dev>
In-Reply-To: <609852@nixpkgs.nixlore.dev>
References: <609852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609852/commits/59d4ecf163fa388139d003aa3cc0c9fb6883d575
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231145553.eEU5TEpAkkqNWKaSbJnoHRQDGkZNOn7yAuJnwS_2Jlc@z>

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/cement/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/cement/default.nix b/pkgs/development/python-modules/cement/default.nix
index 38059cf1cbcb..22db4b27b858 100644
--- a/pkgs/development/python-modules/cement/default.nix
+++ b/pkgs/development/python-modules/cement/default.nix
@@ -30,6 +30,13 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-oSVZrplmcZbN5engQ54f5siLNWoR13qcKuhxNA62jDU=";
   };
 
+  # README is invalid in project.dynamic (must be lowercase) and readme is
+  # already declared statically and pdm-backend 2.5.0+ rejects it during validation.
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'dynamic = ["version", "README"]' 'dynamic = ["version"]'
+  '';
+
   build-system = [ pdm-backend ];
 
   optional-dependencies = {
