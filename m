From: "Martin Sturm" <mstrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add pyalsa
Date: Sat, 21 Mar 2015 17:51:39 +0000
Message-ID: <6922.patch.067139026d8f@nixpkgs.nixlore.dev>
In-Reply-To: <6922@nixpkgs.nixlore.dev>
References: <6922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6922/commits/067139026d8f9ead43b78eea95c3354bff6c2e68
X-GitHub-Login: mstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix    |  2 ++
 pkgs/top-level/python-packages.nix | 17 +++++++++++++++++
 2 files changed, 19 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 23eae3a55986..85eebc2aea1f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8084,6 +8084,8 @@ let
 
   psyco = callPackage ../development/python-modules/psyco { };
 
+  pyalsa = pythonPackages.pyalsa;
+
   pycairo = pythonPackages.pycairo;
 
   pycapnp = pythonPackages.pycapnp;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6f7c3e0163ba..624e83e890c7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8523,6 +8523,23 @@ let
     };
   });
 
+  pyalsa = buildPythonPackage (rec {
+    name = "pyalsa-1.0.29";
+    disabled = isPy3k;
+    buildInputs = [ pkgs.alsaLib ];
+    src = pkgs.fetchurl {
+      url = "ftp://ftp.alsa-project.org/pub/pyalsa/pyalsa-1.0.29.tar.bz2";
+      sha256 = "87ea6d8a2b7a9d7b015cdd84c898dc5e524f770ae6795e0d32ac2234311c953a";
+    };
+
+    meta = {
+      homepage = http://www.alsa-project.org;
+      description = "Python bindings for ALSA lib";
+      platforms = stdenv.lib.platforms.linux;
+      license = with stdenv.lib.licenses; [ lgpl21Plus gpl2 gpl2Plus free ];
+    };
+  });
+
   pybfd = buildPythonPackage rec {
     name = "pybfd-0.1.1";
 
