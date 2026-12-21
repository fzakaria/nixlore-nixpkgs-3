From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] python3Packages.proton-vpn-api-core: 6.3.0 -> 7.0.0
Date: Mon, 21 Dec 2026 21:34:47 +0000
Message-ID: <605724.patch.d12caf098ff9@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/d12caf098ff9c4375c9dfefafceb6c1063517339
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/proton-vpn-api-core/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/proton-vpn-api-core/default.nix b/pkgs/development/python-modules/proton-vpn-api-core/default.nix
index 06848bd59122..7e65da8eb8d2 100644
--- a/pkgs/development/python-modules/proton-vpn-api-core/default.nix
+++ b/pkgs/development/python-modules/proton-vpn-api-core/default.nix
@@ -35,19 +35,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "proton-vpn-api-core";
-  version = "6.3.0";
+  version = "7.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "python-proton-vpn-api-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-26m09Z6TfF24oqE9nbQG8ZX3wIUN4YUOtMegty7x2vU=";
+    hash = "sha256-7LmViJBXvEaVgmWIh0ZbFnLZam8YnAFT+D1uhBzdXjo=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-dn59sbkSuIQJd6+jiqLDPSKENWl9NidHxisXRkIYrZs=";
+    hash = "sha256-ox61x2w93cTjUCNLj5Oh2JEy9xNUZqdums/CI6z6JTo=";
   };
 
   # https://github.com/ProtonVPN/python-proton-vpn-api-core/issues/44
