From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: 1.0.20200401 -> 1.0.20200413
Date: Sat, 25 Apr 2020 10:06:36 +0000
Message-ID: <85984.r400379066@nixpkgs.nixlore.dev>
In-Reply-To: <85984@nixpkgs.nixlore.dev>
References: <85984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85984#pullrequestreview-400379066
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The tests are failing since the kernel module isn't installed into `$out` here.

I fixed it locally with the following changes on top of your branch:

``` diff
diff --git a/pkgs/os-specific/linux/wireguard/default.nix b/pkgs/os-specific/linux/wireguard/default.nix
index 2781a8279d9..28dc4c7beb7 100644
--- a/pkgs/os-specific/linux/wireguard/default.nix
+++ b/pkgs/os-specific/linux/wireguard/default.nix
@@ -14,17 +14,19 @@ stdenv.mkDerivation rec {
     sha256 = "11dpw1inszbc3qjcfnap74kgjxkyyrx90vxv6wmsgkbp8lsl4p66";
   };
 
+  preConfigure = ''
+    cd src
+    sed -i '/depmod/,+1d' Makefile
+  '';
+
   hardeningDisable = [ "pic" ];
 
   KERNELDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
 
   nativeBuildInputs = [ perl bc ] ++ kernel.moduleBuildDependencies;
 
-  preBuild = "cd src";
   buildFlags = [ "module" ];
 
-  installFlags = [ "-C" KERNELDIR "M=$(PWD)" "WIREGUARD_VERSION=${version}"];
-  installTargets = [ "modules_install" ];
   INSTALL_MOD_PATH = placeholder "out";
 
   meta = with stdenv.lib; {
```
