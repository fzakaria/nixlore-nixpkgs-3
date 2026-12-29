From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.rlax: relax flit-core build-system
Date: Tue, 29 Dec 2026 16:27:11 +0000
Message-ID: <608998.patch.f72175d75503@nixpkgs.nixlore.dev>
In-Reply-To: <608998@nixpkgs.nixlore.dev>
References: <608998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608998/commits/f72175d75503c486993dc775d4f367dd7109f8d2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking: https://github.com/NixOS/nixpkgs/issues/607761
---
 pkgs/development/python-modules/rlax/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/rlax/default.nix b/pkgs/development/python-modules/rlax/default.nix
index 26534a560899..37d881fb70b7 100644
--- a/pkgs/development/python-modules/rlax/default.nix
+++ b/pkgs/development/python-modules/rlax/default.nix
@@ -34,6 +34,9 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-CDHoRY6QcgedudojID4Cxw7RWb/LCT5FvZ1dOVDWGMA=";
   };
 
+  pythonRelaxBuildSystem = [
+    "flit-core"
+  ];
   build-system = [
     flit-core
   ];
