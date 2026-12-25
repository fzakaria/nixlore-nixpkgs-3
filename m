From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] python3Packages.libpurecool: drop
Date: Fri, 25 Dec 2026 01:11:11 +0000
Message-ID: <607097.patch.579883479da4@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/579883479da4a3e800e9788fa47f80061ccf151d
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/libpurecool/default.nix    | 52 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 54 deletions(-)
 delete mode 100644 pkgs/development/python-modules/libpurecool/default.nix

diff --git a/pkgs/development/python-modules/libpurecool/default.nix b/pkgs/development/python-modules/libpurecool/default.nix
deleted file mode 100644
index 2c4777d1e1d5..000000000000
--- a/pkgs/development/python-modules/libpurecool/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-  netifaces,
-  paho-mqtt,
-  pycryptodome,
-  requests,
-  six,
-  zeroconf,
-}:
-
-buildPythonPackage rec {
-  pname = "libpurecool";
-  version = "0.6.4";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-HU/EkmWF2noJhjIh1cHb4fDoguLS9LuCYo5E8JaNi88=";
-  };
-
-  # Remove vendorized zeroconf, https://github.com/etheralm/libpurecool/issues/33
-  postPatch = ''
-    rm libpurecool/zeroconf.py
-    substituteInPlace libpurecool/dyson_pure_cool_link.py \
-      --replace-fail "from .zeroconf import ServiceBrowser, Zeroconf" "from zeroconf import ServiceBrowser, Zeroconf"
-  '';
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    netifaces
-    paho-mqtt
-    pycryptodome
-    requests
-    six
-    zeroconf
-  ];
-
-  # Tests are only present in repo, https://github.com/etheralm/libpurecool/issues/36
-  doCheck = false;
-  pythonImportsCheck = [ "libpurecool" ];
-
-  meta = {
-    description = "Python library for Dyson devices";
-    homepage = "http://libpurecool.readthedocs.io";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index e2f44f08c4ed..e7d30402d690 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -458,6 +458,7 @@ mapAliases {
   libgpiod = gpiod; # added 2026-03-30
   libparse-python = lib.warnOnInstantiate "'libparse-python' has been renamed to 'lln-libparse'" lln-libparse; # Added 2026-11-01
   libpass = passlib; # added 2026-11-23
+  libpurecool = throw "'libpurecool' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   libpyfoscam = throw "libpyfoscam was removed because Home Assistant switched to libpyfoscamcgi"; # added 2025-07-03
   libvirt = libvirt-python; # added 2026-07-20
   line_profiler = throw "'line_profiler' has been renamed to/replaced by 'line-profiler'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 40552a8698ff..8c83d3f0bc0c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9893,8 +9893,6 @@ self: super: with self; {
 
   libpulse = callPackage ../development/python-modules/libpulse { };
 
-  libpurecool = callPackage ../development/python-modules/libpurecool { };
-
   libpwquality = lib.pipe pkgs.libpwquality [
     toPythonModule
     (
