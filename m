From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.distrax: relax flit-core build-system
Date: Tue, 29 Dec 2026 16:27:10 +0000
Message-ID: <608998.patch.4587f1cc6e81@nixpkgs.nixlore.dev>
In-Reply-To: <608998@nixpkgs.nixlore.dev>
References: <608998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608998/commits/4587f1cc6e816ded32d592904f54cb5167390b67
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229162710.75HZ9JS7x11j2r9UHpBSAPflTfu6QLesF3ApiI8cwDo@z>

Tracking: https://github.com/NixOS/nixpkgs/issues/607761
---
 pkgs/development/python-modules/distrax/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/distrax/default.nix b/pkgs/development/python-modules/distrax/default.nix
index 2ddcd78bbce8..8ceffaa488cc 100644
--- a/pkgs/development/python-modules/distrax/default.nix
+++ b/pkgs/development/python-modules/distrax/default.nix
@@ -33,6 +33,9 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-mX05qWyGTye+ZIXzU+W8ICz691UgVNIYXFN7oJHPssc=";
   };
 
+  pythonRelaxBuildSystem = [
+    "flit-core"
+  ];
   build-system = [
     flit-core
   ];
