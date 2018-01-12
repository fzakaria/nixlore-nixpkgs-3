From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sigal: Use fetchPypi instead of fetchurl
Date: Fri, 12 Jan 2018 10:33:47 +0000
Message-ID: <33776.patch.0a339f5a55e5@nixpkgs.nixlore.dev>
In-Reply-To: <33776@nixpkgs.nixlore.dev>
References: <33776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33776/commits/0a339f5a55e5dde637dc3f01d1f4d9c7da186c9b
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sigal/default.nix | 8 ++++----
 pkgs/top-level/all-packages.nix          | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/sigal/default.nix b/pkgs/applications/misc/sigal/default.nix
index d66ca8586ec4..e08ccbb025fd 100644
--- a/pkgs/applications/misc/sigal/default.nix
+++ b/pkgs/applications/misc/sigal/default.nix
@@ -1,11 +1,11 @@
-{ lib, buildPythonApplication, fetchurl, pythonPackages }:
+{ lib, buildPythonApplication, fetchPypi, pythonPackages }:
 
 buildPythonApplication rec {
   version = "1.0.1";
-  name    = "sigal-${version}";
+  pname   = "sigal";
 
-  src = fetchurl {
-    url = "mirror://pypi/s/sigal/${name}.tar.gz";
+  src = fetchPypi {
+    inherit version pname;
     sha256 = "198g2r8bii6a0p44mlk1wg07jjv95xpfvnqhhxxziqpizc776b34";
   };
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f23bc44c6a73..426af532a988 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4520,7 +4520,7 @@ with pkgs;
   siege = callPackage ../tools/networking/siege {};
 
   sigal = callPackage ../applications/misc/sigal {
-    inherit (pythonPackages) buildPythonApplication;
+    inherit (pythonPackages) buildPythonApplication fetchPypi;
   };
 
   sigil = libsForQt56.callPackage ../applications/editors/sigil { };
