From: "Petr Rockai" <me@mornfall.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] VMs: Include mount.cifs in the initrd for mounting CIFS filesystems.
Date: Thu, 18 Apr 2013 17:05:07 +0000
Message-ID: <470.patch.3b404d9af3be@nixpkgs.nixlore.dev>
In-Reply-To: <470@nixpkgs.nixlore.dev>
References: <470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470/commits/3b404d9af3be8b12370816d397f262017a6c3918
X-GitHub-Login: mornfall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/vm/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 0710dece1016..d512e8c08347 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -33,6 +33,7 @@ rec {
     }
     ''
       mkdir -p $out/bin
+      mkdir -p $out/sbin
       mkdir -p $out/lib
 
       # Copy what we need from Glibc.
@@ -42,11 +43,12 @@ rec {
 
       # Copy BusyBox.
       cp -pd ${pkgs.busybox}/bin/* ${pkgs.busybox}/sbin/* $out/bin
+      cp ${cifs_utils}/sbin/mount.cifs $out/sbin
 
       # Run patchelf to make the programs refer to the copied libraries.
       for i in $out/bin/* $out/lib/*; do if ! test -L $i; then nuke-refs $i; fi; done
 
-      for i in $out/bin/*; do
+      for i in $out/bin/* $out/sbin/*; do
           if [ -f "$i" -a ! -L "$i" ]; then
               echo "patching $i..."
               patchelf --set-interpreter $out/lib/ld-linux*.so.? --set-rpath $out/lib $i || true
