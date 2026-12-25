From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] python3Packages.lmnotify: drop
Date: Fri, 25 Dec 2026 01:11:13 +0000
Message-ID: <607097.patch.3b777e410f72@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/3b777e410f726d1913eba267cbc76546cdd5bfea
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lmnotify/default.nix       | 37 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/development/python-modules/lmnotify/default.nix

diff --git a/pkgs/development/python-modules/lmnotify/default.nix b/pkgs/development/python-modules/lmnotify/default.nix
deleted file mode 100644
index 8a1211c5425c..000000000000
--- a/pkgs/development/python-modules/lmnotify/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  oauthlib,
-  requests,
-  requests-oauthlib,
-}:
-
-buildPythonPackage rec {
-  pname = "lmnotify";
-  version = "0.0.6";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-cCP7BU2f7QJe9gAI298cvkp3OGijvBv8G1RN7qfZ5PE=";
-  };
-
-  propagatedBuildInputs = [
-    oauthlib
-    requests
-    requests-oauthlib
-  ];
-
-  # Module has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "lmnotify" ];
-
-  meta = {
-    description = "Python package for sending notifications to LaMetric Time";
-    homepage = "https://github.com/keans/lmnotify";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ rhoriguchi ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 80420c0c6812..47a49ddb77f8 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -475,6 +475,7 @@ mapAliases {
   llamaindex-py-client = throw "'llamaindex-pyclient' has been removed as it was removed from upstream"; # Added 2026-04-03
   llfuse = throw "'llfuse' hase been removed, as it depends on fuse2, and is no longer developed. Please use 'mfusepy' instead"; # Added 2026-05-20
   lmcloud = throw "'lmcloud' has been renamed to/replaced by 'pylamarzocco'"; # Converted to throw 2025-10-29
+  lmnotify = throw "'lmnotify' was removed because Home Assistant now uses 'demetriek'"; # added 2026-12-24
   logilab_common = throw "'logilab_common' has been renamed to/replaced by 'logilab-common'"; # Converted to throw 2025-10-29
   loo-py = throw "'loo-py' has been renamed to/replaced by 'loopy'"; # Converted to throw 2025-10-29
   lsprotocol_2025 = lsprotocol; # added 2026-01-05
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 241e944012f9..a460a40a253a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10410,8 +10410,6 @@ self: super: with self; {
 
   lml = callPackage ../development/python-modules/lml { };
 
-  lmnotify = callPackage ../development/python-modules/lmnotify { };
-
   lmstudio = callPackage ../development/python-modules/lmstudio { };
 
   lmtpd = callPackage ../development/python-modules/lmtpd { };
