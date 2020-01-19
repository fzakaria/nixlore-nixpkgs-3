From: "David Anderson" <dave@natulte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Fix mkDerivation nesting.
Date: Sun, 19 Jan 2020 07:52:19 +0000
Message-ID: <78008.patch.104aaca13d77@nixpkgs.nixlore.dev>
In-Reply-To: <78008@nixpkgs.nixlore.dev>
References: <78008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78008/commits/104aaca13d77bb3f317d95b7c0870c834a4aa75b
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tailscale/default.nix | 64 +++++++++++++++---------------
 1 file changed, 31 insertions(+), 33 deletions(-)

diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
index cb6ee80a67c8..c9c34ee845df 100644
--- a/pkgs/servers/tailscale/default.nix
+++ b/pkgs/servers/tailscale/default.nix
@@ -1,43 +1,41 @@
 { stdenv, lib, rpmextract, fetchurl, glibc }:
-{
-  tailscale = stdenv.mkDerivation rec {
-    pname = "tailscale";
-    version = "0.94-236";
+stdenv.mkDerivation rec {
+  pname = "tailscale";
+  version = "0.94-236";
 
-    src = fetchurl {
-      url = "https://tailscale.com/files/dist/tailscale-relay-${version}.x86_64.rpm";
-      sha256 = "b8e7505debba715f1a7c444715fbbbca5a6e3dd6515f35756006fa0daab3b9ea";
-    };
+  src = fetchurl {
+    url = "https://tailscale.com/files/dist/tailscale-relay-${version}.x86_64.rpm";
+    sha256 = "b8e7505debba715f1a7c444715fbbbca5a6e3dd6515f35756006fa0daab3b9ea";
+  };
 
-    buildInputs = [ glibc ];
+  buildInputs = [ glibc ];
 
-    nativeBuildInputs = [ rpmextract ];
+  nativeBuildInputs = [ rpmextract ];
 
-    unpackPhase = ''
-      rpmextract $src
-    '';
+  unpackPhase = ''
+    rpmextract $src
+  '';
 
-    installPhase = let
-      libPath = lib.makeLibraryPath [ glibc ];
-      ldLinux = "${libPath}/ld-linux-x86-64.so.2";
-    in ''
-      mkdir -p $out/usr/sbin
-      cd usr/sbin
-      cp * $out/usr/sbin
+  installPhase = let
+    libPath = lib.makeLibraryPath [ glibc ];
+    ldLinux = "${libPath}/ld-linux-x86-64.so.2";
+  in ''
+    mkdir -p $out/usr/sbin
+    cd usr/sbin
+    cp * $out/usr/sbin
 
-      patchelf --set-rpath "${libPath}" $out/usr/sbin/relaynode
-      patchelf --set-interpreter "${ldLinux}" $out/usr/sbin/relaynode
-      patchelf --set-rpath "${libPath}" $out/usr/sbin/taillogin
-      patchelf --set-interpreter "${ldLinux}" $out/usr/sbin/taillogin
-    '';
+    patchelf --set-rpath "${libPath}" $out/usr/sbin/relaynode
+    patchelf --set-interpreter "${ldLinux}" $out/usr/sbin/relaynode
+    patchelf --set-rpath "${libPath}" $out/usr/sbin/taillogin
+    patchelf --set-interpreter "${ldLinux}" $out/usr/sbin/taillogin
+  '';
 
-    meta = with stdenv.lib; {
-      homepage = "https://www.tailscale.com";
-      description = "A mesh VPN that makes it easy to connect your devices, wherever they are";
-      license = licenses.unfree;
-      platforms = platforms.linux;
-      architectures = [ "amd64" ];
-      maintainers = with maintainers; [ danderson ];
-    };
+  meta = with stdenv.lib; {
+    homepage = "https://www.tailscale.com";
+    description = "A mesh VPN that makes it easy to connect your devices, wherever they are";
+    license = licenses.unfree;
+    platforms = platforms.linux;
+    architectures = [ "amd64" ];
+    maintainers = with maintainers; [ danderson ];
   };
 }
