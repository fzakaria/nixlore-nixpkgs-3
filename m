From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] python3Packages.socid-extractor: relax python-dateutil
Date: Fri, 28 Aug 2026 20:54:54 +0000
Message-ID: <557507.patch.df54a0e7a1ed@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/df54a0e7a1ed0f5d38e914dafb60cf3bf131919c
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205454.qfHtjUByc5txudmqBhkjutSoPh_QyrZhs5tcQyWCYtw@z>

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
 
