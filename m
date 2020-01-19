From: "David Anderson" <dave@natulte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Move binaries into /sbin in the package, not /usr/sbin.
Date: Sun, 19 Jan 2020 07:52:22 +0000
Message-ID: <78008.patch.21166cde4e3d@nixpkgs.nixlore.dev>
In-Reply-To: <78008@nixpkgs.nixlore.dev>
References: <78008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78008/commits/21166cde4e3d88535239d10046a15a14757d383f
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tailscale/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
index 06ad28fe1185..1f69cf1e0ab8 100644
--- a/pkgs/servers/tailscale/default.nix
+++ b/pkgs/servers/tailscale/default.nix
@@ -20,14 +20,14 @@ stdenv.mkDerivation rec {
     libPath = lib.makeLibraryPath [ glibc ];
     ldLinux = "${libPath}/ld-linux-x86-64.so.2";
   in ''
-    mkdir -p $out/usr/sbin
+    mkdir -p $out/sbin
     cd usr/sbin
-    cp * $out/usr/sbin
+    cp * $out/sbin
 
-    patchelf --set-rpath "${libPath}" $out/usr/sbin/relaynode
-    patchelf --set-interpreter "${ldLinux}" $out/usr/sbin/relaynode
-    patchelf --set-rpath "${libPath}" $out/usr/sbin/taillogin
-    patchelf --set-interpreter "${ldLinux}" $out/usr/sbin/taillogin
+    patchelf --set-rpath "${libPath}" $out/sbin/relaynode
+    patchelf --set-interpreter "${ldLinux}" $out/sbin/relaynode
+    patchelf --set-rpath "${libPath}" $out/sbin/taillogin
+    patchelf --set-interpreter "${ldLinux}" $out/sbin/taillogin
   '';
 
   meta = with stdenv.lib; {
