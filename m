From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.arviz-plots: relax flit-core
Date: Sun, 27 Dec 2026 14:52:35 +0000
Message-ID: <608081.patch.db22afb3041f@nixpkgs.nixlore.dev>
In-Reply-To: <608081@nixpkgs.nixlore.dev>
References: <608081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608081/commits/db22afb3041ff427aa2151093abda57b95bdcb0a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking: https://github.com/NixOS/nixpkgs/issues/607761
---
 pkgs/development/python-modules/arviz-plots/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/arviz-plots/default.nix b/pkgs/development/python-modules/arviz-plots/default.nix
index 34961ca910e2..d8f612c5d164 100644
--- a/pkgs/development/python-modules/arviz-plots/default.nix
+++ b/pkgs/development/python-modules/arviz-plots/default.nix
@@ -56,6 +56,10 @@ buildPythonPackage (finalAttrs: {
     flit-core
   ];
 
+  pythonRelaxBuildSystem = [
+    "flit-core"
+  ];
+
   dependencies = [
     arviz-base
     arviz-stats
