From: "Carlos D'Agostino" <m@cdagostino.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] py3status: add dbus-python dependency
Date: Wed, 30 Oct 2019 13:05:04 +0000
Message-ID: <72297.patch.e26872d0b798@nixpkgs.nixlore.dev>
In-Reply-To: <72297@nixpkgs.nixlore.dev>
References: <72297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72297/commits/e26872d0b798f63a458777e3d9da5b2c165c72e9
X-GitHub-Login: carlosdagos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the spotify module work.
---
 pkgs/development/python-modules/py3status/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/py3status/default.nix b/pkgs/development/python-modules/py3status/default.nix
index 142c7cc22570..79b80fb11f0c 100644
--- a/pkgs/development/python-modules/py3status/default.nix
+++ b/pkgs/development/python-modules/py3status/default.nix
@@ -9,6 +9,7 @@
 , pygobject3
 , pyserial
 , setuptools
+, dbus-python
 
 , file
 , acpi
@@ -32,7 +33,7 @@ buildPythonPackage rec {
 
   doCheck = false;
   propagatedBuildInputs = [
-    pytz requests tzlocal i3ipc pydbus pygobject3 pyserial setuptools
+    pytz requests tzlocal i3ipc pydbus pygobject3 pyserial setuptools dbus-python
   ];
   buildInputs = [ file ];
   prePatch = ''
