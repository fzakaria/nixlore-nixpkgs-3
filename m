From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] build-fhs-userenv: make use of dynamic linker config
Date: Mon, 15 Apr 2019 11:28:41 +0000
Message-ID: <59595.patch.4615d3bf99fd@nixpkgs.nixlore.dev>
In-Reply-To: <59595@nixpkgs.nixlore.dev>
References: <59595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59595/commits/4615d3bf99fd5abeda6d97f4041e4aeb72574fb4
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures the right order. When using LD_LIBRARY_PATH, /usr/lib is
checked *first* instead of last (which is normal behaviour on non-nixos
systems).

This can lead to issues. One example is a self-compiled python, which
links to libpython2.7.so. It may have /path/to/custom/compiled/python in
its `runpath`, but it will link to /usr/lib/libpython2.7 anyway since
/usr/lib is in LD_LIBRARY_PATH. This means the wrong python version will
be executed, leading to very confusing behavior.
---
 pkgs/build-support/build-fhs-userenv/env.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-fhs-userenv/env.nix b/pkgs/build-support/build-fhs-userenv/env.nix
index c0f741b62886..e600f8ee5018 100644
--- a/pkgs/build-support/build-fhs-userenv/env.nix
+++ b/pkgs/build-support/build-fhs-userenv/env.nix
@@ -50,7 +50,7 @@ let
   etcProfile = writeText "profile" ''
     export PS1='${name}-chrootenv:\u@\h:\w\$ '
     export LOCALE_ARCHIVE='/usr/lib/locale/locale-archive'
-    export LD_LIBRARY_PATH='/run/opengl-driver/lib:/run/opengl-driver-32/lib:/usr/lib:/usr/lib32'
+    export LD_LIBRARY_PATH='/run/opengl-driver/lib:/run/opengl-driver-32/lib'
     export PATH='/run/wrappers/bin:/usr/bin:/usr/sbin'
     export TZDIR='/etc/zoneinfo'
 
@@ -182,6 +182,13 @@ let
         ln -s "$i"
       fi
     done
+
+    # Configure the dynamic linker to look at the default locations (which
+    # it normally doesn't do on nix).
+    cat > etc/nix-ld.so.conf << "EOF
+    /lib
+    /usr/lib
+    EOF
   '';
 
 in stdenv.mkDerivation {
