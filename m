From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] python3Packages.aioelectricitymaps: 1.2.1 -> 1.2.2
Date: Fri, 28 Aug 2026 20:55:18 +0000
Message-ID: <557507.patch.5683c06eefc6@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/5683c06eefc64f05538fb2eab64faf0f61a7347f
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205518.eykRl47s3BzVu32bfMleCwLTwB2QkcBAQSR735vwu9s@z>

Changelog: https://github.com/jpbede/aioelectricitymaps/releases/tag/v1.2.2
---
 .../python-modules/aioelectricitymaps/default.nix        | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/aioelectricitymaps/default.nix b/pkgs/development/python-modules/aioelectricitymaps/default.nix
index 80b7a30b6100..fc71321eb917 100644
--- a/pkgs/development/python-modules/aioelectricitymaps/default.nix
+++ b/pkgs/development/python-modules/aioelectricitymaps/default.nix
@@ -16,20 +16,17 @@
 
 buildPythonPackage rec {
   pname = "aioelectricitymaps";
-  version = "1.2.1";
+  version = "1.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jpbede";
     repo = "aioelectricitymaps";
     tag = "v${version}";
-    hash = "sha256-9N99xmCFh9/4PGPeKhbk5zmkHKoRVJSKfSJHcFPcGn8=";
+    hash = "sha256-eydmLW0wxU8y5QRSztbbfmkazSyRYVDSbm4VEa19mdE=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.13.12,<0.14" "uv_build"
-  '';
+  pythonRelaxBuildSystem = true;
 
   build-system = [ uv-build ];
 
