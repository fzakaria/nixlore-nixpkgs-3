From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] python3Packages.sleepyq: drop
Date: Fri, 25 Dec 2026 01:11:55 +0000
Message-ID: <607097.patch.f4a2d6f18f71@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/f4a2d6f18f713da596a20600df303345cd270afa
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sleepyq/default.nix        | 34 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/development/python-modules/sleepyq/default.nix

diff --git a/pkgs/development/python-modules/sleepyq/default.nix b/pkgs/development/python-modules/sleepyq/default.nix
deleted file mode 100644
index b0ccfaceef72..000000000000
--- a/pkgs/development/python-modules/sleepyq/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  inflection,
-  requests,
-}:
-
-buildPythonPackage rec {
-  pname = "sleepyq";
-  version = "0.8.1";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-+7zj4+FtI6UAlCBBgC/Bf6ta28ndf4cXJtzR92/PH64=";
-  };
-
-  propagatedBuildInputs = [
-    inflection
-    requests
-  ];
-
-  # Project has no tests
-  doCheck = false;
-  pythonImportsCheck = [ "sleepyq" ];
-
-  meta = {
-    description = "Python module for SleepIQ API";
-    homepage = "https://github.com/technicalpickles/sleepyq";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 166722f1bd1f..e576ed04f1f4 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -873,6 +873,7 @@ mapAliases {
   skybellpy = throw "'skybellpy' was removed because Home Assistant now uses 'aioskybell'"; # added 2026-12-24
   slackclient = throw "'slackclient' has been renamed to/replaced by 'slack-sdk'"; # Converted to throw 2025-10-29
   sleekxmpp = throw "'sleekxmpp' has been removed because it was deprecated in favor of 'slixmpp'"; # added 2026-01-19
+  sleepyq = throw "'sleepyq' was removed because Home Assistant now uses 'asyncsleepiq'"; # added 2026-12-24
   slicedimage = throw "'slicedimage' has been removed because it was unused"; # Added 2026-08-14
   slugid = throw "'slugid' has been removed as it was deprecated upstream."; # Added 2026-09-04
   smart_open = throw "'smart_open' has been renamed to/replaced by 'smart-open'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a8d7b10a1c8c..a42f410c7c6c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19564,8 +19564,6 @@ self: super: with self; {
 
   sleekxmppfs = callPackage ../development/python-modules/sleekxmppfs { };
 
-  sleepyq = callPackage ../development/python-modules/sleepyq { };
-
   slepc4py = toPythonModule (
     pkgs.slepc.override {
       pythonSupport = true;
