From: "Michael Fellinger" <m.fellinger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuse: /dev/fuse should have fuse group
Date: Tue, 09 Sep 2014 12:04:12 +0000
Message-ID: <4011.patch.9257dc0d7974@nixpkgs.nixlore.dev>
In-Reply-To: <4011@nixpkgs.nixlore.dev>
References: <4011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4011/commits/9257dc0d79741f561dc621db1cbfd1b6abe3c854
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix              |  1 +
 pkgs/os-specific/linux/fuse/default.nix | 14 +++++++++-----
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 37531ad1cdfd..5bb47c100a88 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -271,6 +271,7 @@
       riemann = 137;
       riemanndash = 138;
       uhub = 142;
+      fuse = 143;
 
       # When adding a gid, make sure it doesn't match an existing uid. And don't use gids above 399!
 
diff --git a/pkgs/os-specific/linux/fuse/default.nix b/pkgs/os-specific/linux/fuse/default.nix
index d6513f7ebb53..d572fa98d63a 100644
--- a/pkgs/os-specific/linux/fuse/default.nix
+++ b/pkgs/os-specific/linux/fuse/default.nix
@@ -2,20 +2,24 @@
 
 stdenv.mkDerivation rec {
   name = "fuse-2.9.3";
-  
+
   builder = ./builder.sh;
-  
+
   src = fetchurl {
     url = "mirror://sourceforge/fuse/${name}.tar.gz";
     sha256 = "071r6xjgssy8vwdn6m28qq1bqxsd2bphcd2mzhq0grf5ybm87sqb";
   };
-  
+
   configureFlags = "--disable-kernel-module";
-  
+
   buildInputs = [ utillinux ];
-  
+
   inherit utillinux;
 
+  services.udev.extraRules = ''
+    KERNEL=="fuse", OWNER="root", GROUP="fuse", MODE="0660", TAG+="systemd"
+  '';
+
   meta = with stdenv.lib; {
     homepage = http://fuse.sourceforge.net/;
     description = "Kernel module and library that allows filesystems to be implemented in user space";
