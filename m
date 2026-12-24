From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rtmapi: drop
Date: Thu, 24 Dec 2026 20:19:52 +0000
Message-ID: <607020.patch.393183e72263@nixpkgs.nixlore.dev>
In-Reply-To: <607020@nixpkgs.nixlore.dev>
References: <607020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607020/commits/393183e722638b2e8ae3a57980b5d72550efc836
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rtmapi/default.nix         | 45 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 47 deletions(-)
 delete mode 100644 pkgs/development/python-modules/rtmapi/default.nix

diff --git a/pkgs/development/python-modules/rtmapi/default.nix b/pkgs/development/python-modules/rtmapi/default.nix
deleted file mode 100644
index 17bc6465fadd..000000000000
--- a/pkgs/development/python-modules/rtmapi/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromBitbucket,
-  setuptools,
-  httplib2,
-}:
-
-buildPythonPackage rec {
-  pname = "rtmapi";
-  version = "0.7.2";
-  pyproject = true;
-
-  src = fetchFromBitbucket {
-    owner = "rtmapi";
-    repo = "rtmapi";
-    rev = "release-${version}";
-    hash = "sha256-+aJ7T5bE+N9bINf6S3v48wUGXQ/ikz1Xb15xWbConT4=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  dependencies = [
-    httplib2
-  ];
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "use_2to3=True," ""
-  '';
-
-  # package has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "rtmapi" ];
-
-  meta = {
-    description = "API package for rememberthemilk.com";
-    homepage = "https://bitbucket.org/rtmapi/rtmapi";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.jamiemagee ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 10997c983be5..7ba05d4b8a4c 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -761,6 +761,7 @@ mapAliases {
   robotframework-tools = throw "'robotframework-tools' has been removed because it is unmaintained"; # Added 2026-01-19
   roman-numerals-py = roman-numerals; # added 2025-12-03
   ROPGadget = throw "'ROPGadget' has been renamed to/replaced by 'ropgadget'"; # Converted to throw 2025-10-29
+  rtmapi = throw "'rtmapi' was removed because its upstream repository is gone and Home Assistant now uses 'aiortm'"; # added 2026-12-24
   rtslib = throw "'rtslib' has been renamed to/replaced by 'rtslib-fb'"; # Converted to throw 2025-10-29
   rtsp-to-webrtc = throw "rtsp-to-webrtc has been removed because it is unmaintained"; # added 2025-09-20
   ruamel_base = throw "'ruamel_base' has been renamed to/replaced by 'ruamel-base'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 00cf4bbc65b3..8b633a2761e8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18954,8 +18954,6 @@ self: super: with self; {
 
   rtfunicode = callPackage ../development/python-modules/rtfunicode { };
 
-  rtmapi = callPackage ../development/python-modules/rtmapi { };
-
   rtmidi-python = callPackage ../development/python-modules/rtmidi-python { };
 
   rtmixer = callPackage ../development/python-modules/rtmixer { };
