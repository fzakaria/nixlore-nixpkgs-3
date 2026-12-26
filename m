From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xclim: fix build
Date: Sat, 26 Dec 2026 03:07:08 +0000
Message-ID: <607482.patch.e3716d93c948@nixpkgs.nixlore.dev>
In-Reply-To: <607482@nixpkgs.nixlore.dev>
References: <607482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607482/commits/e3716d93c948ae79e9cd3cba2934b0e5f07c79a1
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/xclim/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/xclim/default.nix b/pkgs/development/python-modules/xclim/default.nix
index 3dcba6ddd96a..d3918b599ad3 100644
--- a/pkgs/development/python-modules/xclim/default.nix
+++ b/pkgs/development/python-modules/xclim/default.nix
@@ -45,6 +45,11 @@ buildPythonPackage rec {
     hash = "sha256-1XuviMw8roOmrzRJZOX9x7Xf7HjElmbE1GC50RKg9XY=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'flit_core >=3.11.0,<4' 'flit_core >=3.11.0'
+  '';
+
   build-system = [
     flit
     setuptools
