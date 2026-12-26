From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.utitools: fix build
Date: Sat, 26 Dec 2026 01:00:12 +0000
Message-ID: <607462.patch.4557f4b0906d@nixpkgs.nixlore.dev>
In-Reply-To: <607462@nixpkgs.nixlore.dev>
References: <607462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607462/commits/4557f4b0906d5a395e07cea831ef0e5a18a00a64
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/utitools/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/utitools/default.nix b/pkgs/development/python-modules/utitools/default.nix
index 3888c79f1674..03c07a18447e 100644
--- a/pkgs/development/python-modules/utitools/default.nix
+++ b/pkgs/development/python-modules/utitools/default.nix
@@ -22,6 +22,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-mx9vcMCeDTJyWJKm0Ci9IEAPCNfx9NvPGC8cuNYnH1M=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "flit_core >=3.2,<4" "flit_core"
+  '';
+
   build-system = [ flit-core ];
   dependencies = lib.optionals stdenv.hostPlatform.isDarwin [
     pyobjc-core
