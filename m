From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.arviz: relax flit-core
Date: Sun, 27 Dec 2026 14:52:36 +0000
Message-ID: <608081.patch.ed43d67c8218@nixpkgs.nixlore.dev>
In-Reply-To: <608081@nixpkgs.nixlore.dev>
References: <608081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608081/commits/ed43d67c8218faf6876516bb1c029fda73da3df2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking: https://github.com/NixOS/nixpkgs/issues/607761
---
 pkgs/development/python-modules/arviz/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/arviz/default.nix b/pkgs/development/python-modules/arviz/default.nix
index ab62695e2230..e557ab6212cf 100644
--- a/pkgs/development/python-modules/arviz/default.nix
+++ b/pkgs/development/python-modules/arviz/default.nix
@@ -31,6 +31,10 @@ buildPythonPackage (finalAttrs: {
     flit-core
   ];
 
+  pythonRelaxBuildSystem = [
+    "flit-core"
+  ];
+
   dependencies = [
     arviz-base
     arviz-plots
