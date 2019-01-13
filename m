From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] system-boot-builder: pyflakes fixups
Date: Sun, 13 Jan 2019 23:05:40 +0000
Message-ID: <53901.patch.91459dcc9585@nixpkgs.nixlore.dev>
In-Reply-To: <53901@nixpkgs.nixlore.dev>
References: <53901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53901/commits/91459dcc95855e9baa5b470fde1204a10bb00d31
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/boot/loader/systemd-boot/systemd-boot-builder.py   | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
index be549b0108a6..7194d4af2e1c 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
@@ -7,13 +7,11 @@ import errno
 import subprocess
 import glob
 import tempfile
-import errno
 import warnings
 import ctypes
 libc = ctypes.CDLL("libc.so.6")
 import re
 import datetime
-import glob
 import os.path
 
 def copy_if_not_exists(source, dest):
@@ -46,7 +44,7 @@ def write_loader_conf(profile, generation):
             f.write("default nixos-%s-generation-%d\n" % (profile, generation))
         else:
             f.write("default nixos-generation-%d\n" % (generation))
-        if not @editor@:
+        if "@editor@" != "1":
             f.write("editor 0\n");
         f.write("console-mode @consoleMode@\n");
     os.rename("@efiSysMountPoint@/loader/loader.conf.tmp", "@efiSysMountPoint@/loader/loader.conf")
