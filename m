From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/88] libblockdev: Propagate six, pygobject3 and GI
Date: Sun, 25 Dec 2016 06:10:08 +0000
Message-ID: <21403.patch.633f8c3f446c@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/633f8c3f446c8378d92cd85cc18b7f01e6049c5c
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The six library is a dependency of the library, so add it to the
propagatedBuildInputs.

In addition, pygobject3 and gobjectIntrospection need to be propagated
as well if we want to use this library from within Python, which is its
primary use-case.

If we don't want this propagation, we could add a flag "withPython" or
something similar so that the Python-specific parts are bound to a
condition. Right now however, the only package which is going to use
libblockdev is blivet.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/libraries/libblockdev/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libblockdev/default.nix b/pkgs/development/libraries/libblockdev/default.nix
index 58549751cca2..2fc45352fda9 100644
--- a/pkgs/development/libraries/libblockdev/default.nix
+++ b/pkgs/development/libraries/libblockdev/default.nix
@@ -83,11 +83,13 @@ in stdenv.mkDerivation rec {
 
   buildInputs = [
     (volume_key.override { inherit (python3Packages) python; })
-    parted libbytesize python3Packages.python glib gobjectIntrospection
-    cryptsetup nss nspr devicemapper udev kmod dmraid libuuid
+    parted libbytesize python3Packages.python glib cryptsetup nss nspr
+    devicemapper udev kmod dmraid libuuid
   ];
 
-  propagatedBuildInputs = [ python3Packages.pygobject3 ];
+  propagatedBuildInputs = [
+    python3Packages.pygobject3 python3Packages.six gobjectIntrospection
+  ];
 
   NIX_CFLAGS_COMPILE = let
     mkDefine = prog: path: "-D${prog}_BIN_PATH=\"${path}\"";
