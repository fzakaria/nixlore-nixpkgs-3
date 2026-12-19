From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.python-markdown-math: migrate to finalAttrs
Date: Sat, 19 Dec 2026 21:30:16 +0000
Message-ID: <604807.patch.d377162caea9@nixpkgs.nixlore.dev>
In-Reply-To: <604807@nixpkgs.nixlore.dev>
References: <604807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604807/commits/d377162caea9196863cf0421cf24d820c835b871
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219213016.6eQw5Hi7eP7f8G_FQZhaW_4G50E5if4utFJmu7dax90@z>

---
 .../python-modules/python-markdown-math/default.nix         | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-markdown-math/default.nix b/pkgs/development/python-modules/python-markdown-math/default.nix
index 9e4be0a4d5a3..93e90e5316b8 100644
--- a/pkgs/development/python-modules/python-markdown-math/default.nix
+++ b/pkgs/development/python-modules/python-markdown-math/default.nix
@@ -6,7 +6,7 @@
   markdown,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-markdown-math";
   version = "0.10";
   pyproject = true;
@@ -14,7 +14,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "mitya57";
     repo = "python-markdown-math";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-mNea/gk6WHpdEbkt11QYRyrKFwgYlKbssCO4TDrNIy0=";
   };
 
@@ -28,4 +28,4 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ klntsky ];
   };
-}
+})
