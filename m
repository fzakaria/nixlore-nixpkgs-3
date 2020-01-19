From: "David Anderson" <dave@natulte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] tailscale: init at 0.94-236.
Date: Sun, 19 Jan 2020 07:52:18 +0000
Message-ID: <78008.patch.156ae9cc8e57@nixpkgs.nixlore.dev>
In-Reply-To: <78008@nixpkgs.nixlore.dev>
References: <78008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78008/commits/156ae9cc8e57de003f46041ccb1724b6a0705353
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tailscale/default.nix | 43 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/servers/tailscale/default.nix

diff --git a/pkgs/servers/tailscale/default.nix b/pkgs/servers/tailscale/default.nix
new file mode 100644
index 000000000000..cb6ee80a67c8
--- /dev/null
+++ b/pkgs/servers/tailscale/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, lib, rpmextract, fetchurl, glibc }:
+{
+  tailscale = stdenv.mkDerivation rec {
+    pname = "tailscale";
+    version = "0.94-236";
+
+    src = fetchurl {
+      url = "https://tailscale.com/files/dist/tailscale-relay-${version}.x86_64.rpm";
+      sha256 = "b8e7505debba715f1a7c444715fbbbca5a6e3dd6515f35756006fa0daab3b9ea";
+    };
+
+    buildInputs = [ glibc ];
+
+    nativeBuildInputs = [ rpmextract ];
+
+    unpackPhase = ''
+      rpmextract $src
+    '';
+
+    installPhase = let
+      libPath = lib.makeLibraryPath [ glibc ];
+      ldLinux = "${libPath}/ld-linux-x86-64.so.2";
+    in ''
+      mkdir -p $out/usr/sbin
+      cd usr/sbin
+      cp * $out/usr/sbin
+
+      patchelf --set-rpath "${libPath}" $out/usr/sbin/relaynode
+      patchelf --set-interpreter "${ldLinux}" $out/usr/sbin/relaynode
+      patchelf --set-rpath "${libPath}" $out/usr/sbin/taillogin
+      patchelf --set-interpreter "${ldLinux}" $out/usr/sbin/taillogin
+    '';
+
+    meta = with stdenv.lib; {
+      homepage = "https://www.tailscale.com";
+      description = "A mesh VPN that makes it easy to connect your devices, wherever they are";
+      license = licenses.unfree;
+      platforms = platforms.linux;
+      architectures = [ "amd64" ];
+      maintainers = with maintainers; [ danderson ];
+    };
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 37829bedefbf..52ac8f6c2f26 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6660,6 +6660,8 @@ in
 
   t1utils = callPackage ../tools/misc/t1utils { };
 
+  tailscale = callPackage ../servers/tailscale {};
+
   talkfilters = callPackage ../misc/talkfilters {};
 
   znapzend = callPackage ../tools/backup/znapzend { };
