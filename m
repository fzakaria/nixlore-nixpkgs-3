From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/41] iscsitarget: Use kernel.dev instead of kernelDev
Date: Tue, 26 Mar 2013 01:51:13 +0000
Message-ID: <412.patch.36e4fc306ed3@nixpkgs.nixlore.dev>
In-Reply-To: <412@nixpkgs.nixlore.dev>
References: <412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412/commits/36e4fc306ed3ba908291bfebb73e524b792da2a2
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build, tarball 404s

Signed-off-by: Shea Levy <shea@shealevy.com>
---
 pkgs/os-specific/linux/iscsitarget/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/iscsitarget/default.nix b/pkgs/os-specific/linux/iscsitarget/default.nix
index e07409aa08d3..4d103dc9e424 100644
--- a/pkgs/os-specific/linux/iscsitarget/default.nix
+++ b/pkgs/os-specific/linux/iscsitarget/default.nix
@@ -1,23 +1,23 @@
-{ stdenv, fetchurl, kernelDev, module_init_tools}:
+{ stdenv, fetchurl, kernel, kmod}:
 
 stdenv.mkDerivation rec {
-  name = "iscsitarget-1.4.20.2-${kernelDev.version}";
+  name = "iscsitarget-1.4.20.2-${kernel.version}";
   
   src = fetchurl {
     url = "mirror://sourceforge/iscsitarget/iscsitarget/1.4.20.2/${name}.tar.gz";
     sha256 = "126kp0yc7vmvdbaw2xfav89340b0h91dvvyib5qbvyrq40n8wg0g";
   };
   
-  KSRC = "${kernelDev}/lib/modules/*/build";
+  KSRC = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
   
   DESTDIR = "$(out)";
   
   preConfigure = ''
-    export PATH=$PATH:${module_init_tools}/sbin
+    export PATH=$PATH:${kmod}/sbin
     sed -i 's|/usr/|/|' Makefile
   '';
   
-  buildInputs = [ module_init_tools ];
+  buildInputs = [ kmod ];
   
   meta = {
     description = "iSCSI Enterprise Target (IET), software for building an iSCSI storage system on Linux";
