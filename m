From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.socid-extractor: relax python-dateutil
Date: Fri, 01 Jan 2027 12:30:41 +0000
Message-ID: <610129.patch.df54a0e7a1ed@nixpkgs.nixlore.dev>
In-Reply-To: <610129@nixpkgs.nixlore.dev>
References: <610129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610129/commits/df54a0e7a1ed0f5d38e914dafb60cf3bf131919c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/socid-extractor/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/socid-extractor/default.nix b/pkgs/development/python-modules/socid-extractor/default.nix
index d64e1e40d65b..6957d2105a19 100644
--- a/pkgs/development/python-modules/socid-extractor/default.nix
+++ b/pkgs/development/python-modules/socid-extractor/default.nix
@@ -20,7 +20,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-7fNKXEYBkyO42pDH71onqwAp6HvfuVrZlIHwjnJ0uPs=";
   };
 
-  pythonRelaxDeps = [ "beautifulsoup4" ];
+  pythonRelaxDeps = [
+    "beautifulsoup4"
+    "python-dateutil"
+  ];
 
   build-system = [ setuptools ];
 
