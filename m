From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.orbax-export: relax flit-core
Date: Tue, 29 Dec 2026 10:58:27 +0000
Message-ID: <608877.patch.c809c2b02b7b@nixpkgs.nixlore.dev>
In-Reply-To: <608877@nixpkgs.nixlore.dev>
References: <608877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608877/commits/c809c2b02b7ba643b0a8f17579015fcb5217a2bf
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking: https://github.com/NixOS/nixpkgs/issues/607761
---
 pkgs/development/python-modules/orbax-export/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/orbax-export/default.nix b/pkgs/development/python-modules/orbax-export/default.nix
index 0bbeac1778ef..c50d390d4607 100644
--- a/pkgs/development/python-modules/orbax-export/default.nix
+++ b/pkgs/development/python-modules/orbax-export/default.nix
@@ -39,6 +39,9 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-VE7vVk4qbxfNEbEWf+vjSLe3z1bZV13plKM9VhPdVoo=";
   };
 
+  pythonRelaxBuildSystem = [
+    "flit-core"
+  ];
   build-system = [
     flit-core
   ];
