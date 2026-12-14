From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: build driver with kernelModuleMakeFlags
Date: Mon, 14 Dec 2026 18:11:30 +0000
Message-ID: <580470.c7709112953@nixpkgs.nixlore.dev>
In-Reply-To: <580470@nixpkgs.nixlore.dev>
References: <580470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580470#issuecomment-7709112953
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does the patch contain more hunks than this?

```patch
diff --git a/pkgs/os-specific/linux/sysdig/default.nix b/pkgs/os-specific/linux/sysdig/default.nix
index bbf03f18e69c..5e000c913555 100644
--- a/pkgs/os-specific/linux/sysdig/default.nix
+++ b/pkgs/os-specific/linux/sysdig/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   kernel,
+  kernelModuleMakeFlags ? [ ],
   installShellFiles,
   pkg-config,
   luajit,
@@ -161,21 +162,7 @@ stdenv.mkDerivation {
       rmdir $out/etc
     ''
     + lib.optionalString (kernel != null) ''
-      make install_driver
-      kernel_dev=${kernel.dev}
-      kernel_dev=''${kernel_dev#${builtins.storeDir}/}
-      kernel_dev=''${kernel_dev%%-linux*dev*}
-      if test -f "$out/lib/modules/${kernel.modDirVersion}/extra/scap.ko"; then
-          sed -i "s#$kernel_dev#................................#g" $out/lib/modules/${kernel.modDirVersion}/extra/scap.ko
-      else
-          for i in $out/lib/modules/${kernel.modDirVersion}/{extra,updates}/scap.ko.xz; do
-            if test -f "$i"; then
-              xz -d $i
-              sed -i "s#$kernel_dev#................................#g" ''${i%.xz}
-              xz -9 ''${i%.xz}
-            fi
-          done
-      fi
+      make install_driver ${lib.escapeShellArgs kernelModuleMakeFlags}
     '';

   meta = {
```

Split the rest out in separate commits or remove?
