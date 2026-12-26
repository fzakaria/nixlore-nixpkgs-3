From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.utitools: fix build
Date: Sat, 26 Dec 2026 01:00:12 +0000
Message-ID: <607462.patch.21e7a66c342c@nixpkgs.nixlore.dev>
In-Reply-To: <607462@nixpkgs.nixlore.dev>
References: <607462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607462/commits/21e7a66c342c36174cd41fa48958193ed764dccb
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/utitools/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/utitools/default.nix b/pkgs/development/python-modules/utitools/default.nix
index 3888c79f1674..90bdfa87bd90 100644
--- a/pkgs/development/python-modules/utitools/default.nix
+++ b/pkgs/development/python-modules/utitools/default.nix
@@ -23,6 +23,9 @@ buildPythonPackage (finalAttrs: {
   };
 
   build-system = [ flit-core ];
+
+  pythonRelaxBuildSystem = [ "flit-core" ];
+
   dependencies = lib.optionals stdenv.hostPlatform.isDarwin [
     pyobjc-core
     pyobjc-framework-Cocoa
