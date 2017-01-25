From: "Guillaume Maudoux" <layus.on@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.fastimport: 0.9.4 -> 0.9.6
Date: Wed, 25 Jan 2017 16:09:46 +0000
Message-ID: <22137.patch.bde2ac63c112@nixpkgs.nixlore.dev>
In-Reply-To: <22137@nixpkgs.nixlore.dev>
References: <22137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22137/commits/bde2ac63c112b886e13270412b9541396adcf90e
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fastimport supports py3k. Enabling.
---
 pkgs/top-level/python-packages.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c9f43c2870f..b94a5d5848b1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11022,14 +11022,11 @@ in {
 
   fastimport = buildPythonPackage rec {
     name = "fastimport-${version}";
-    version = "0.9.4";
-
-    # Judging from SyntaxError
-    disabled = isPy3k;
+    version = "0.9.6";
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/f/fastimport/${name}.tar.gz";
-      sha256 = "0k8x7552ypx9rc14vbsvg2lc6z0r8pv9laah28pdwyynbq10825d";
+      sha256 = "1aqjsin4rmqm7ln4j0p73fzxifws6c6ikgyhav7r137m2ixsxl43";
     };
 
     checkPhase = ''
