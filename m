From: "Alexei Robyn" <shados@shados.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/xen-dom0: Allow for both EFI+BIOS booting in one config
Date: Tue, 30 Apr 2019 12:59:53 +0000
Message-ID: <60485.patch.6797da2f765c@nixpkgs.nixlore.dev>
In-Reply-To: <60485@nixpkgs.nixlore.dev>
References: <60485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60485/commits/6797da2f765c60b0abe1f06235029e6a3c45aec0
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/boot/loader/grub/install-grub.pl   | 182 ++++++++++--------
 1 file changed, 102 insertions(+), 80 deletions(-)

diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
index 00653e993913..d45494df2610 100644
--- a/nixos/modules/system/boot/loader/grub/install-grub.pl
+++ b/nixos/modules/system/boot/loader/grub/install-grub.pl
@@ -229,7 +229,7 @@ sub GrubFs {
 }
 my $grubBoot = GrubFs($bootPath);
 my $grubStore;
-if ($copyKernels == 0) {
+unless ($copyKernels) {
     $grubStore = GrubFs($storePath);
 }
 my $extraInitrdPath;
@@ -255,7 +255,7 @@ if ($grubVersion == 1) {
 }
 
 else {
-    if ($copyKernels == 0) {
+    unless ($copyKernels) {
         $conf .= "
             " . $grubStore->search;
     }
@@ -339,119 +339,143 @@ $conf .= "\n";
 my %copied;
 mkpath("$bootPath/kernels", 0, 0755) if $copyKernels;
 
-sub copyToKernelsDir {
-    my ($path) = @_;
-    return $grubStore->path . substr($path, length("/nix/store")) unless $copyKernels;
-    my $name = copyStoreFileToBootSubdir($path, "kernels");
-    my $dst = "$bootPath/kernels/$name";
-    $copied{$dst} = 1;
-    return ($grubBoot->path eq "/" ? "" : $grubBoot->path) . "/kernels/$name";
-}
+my $efiTarget = getEfiTarget();
 
-sub copyStoreFileToBootSubdir {
-    my ($storePath, $dstDir) = @_;
-    $storePath =~ /\/nix\/store\/(.*)/ or die;
-    my $dstName = $1; $dstName =~ s/\//-/g;
-    return copyStoreFileToBootLocation($storePath, $dstDir, $dstName);
+sub prefixGrubDevPath {
+    my ($subpath) = @_;
+    return ($grubBoot->path eq "/" ? "/" : $grubBoot->path) . $subpath;
 }
-sub copyStoreFileToBootLocation {
-    my ($storePath, $dstDir, $dstName) = @_;
-    $storePath =~ /\/nix\/store\/(.*)/ or die;
-    my $dst = "$bootPath/$dstDir/$dstName";
+
+sub atomicCopy {
+    my ($src, $dst) = @_;
     # Don't copy the file if $dst already exists.  This means that we
     # have to create $dst atomically to prevent partially copied
     # kernels or initrd if this script is ever interrupted.
     if (! -e $dst) {
         my $tmp = "$dst.tmp";
-        copy $storePath, $tmp or die "cannot copy $storePath to $tmp\n";
+        copy $src, $tmp or die "cannot copy $src to $tmp\n";
         rename $tmp, $dst or die "cannot rename $tmp to $dst\n";
     }
-    return "$dstName";
 }
 
-sub addEntry {
-    my ($name, $path) = @_;
-    return unless -e "$path/kernel" && -e "$path/initrd";
+sub copyStoreFileToBootLocation {
+    my ($storePath, $subpath, $dstName) = @_;
+    $storePath =~ /\/nix\/store\/(.*)/ or die;
+    my $dst = "$bootPath/$subpath/$dstName";
+    atomicCopy($storePath, $dst);
+    return prefixGrubDevPath("$subpath/$dstName");
+}
 
-    my $xen = undef;
-    my $xenParams = -e "$path/xen-params" ? readFile("$path/xen-params") : "";
-    if (-e "$path/xen.efi" && -e "$path/xen.cfg" && $grubEfi ne "") {
-        return setupXenEfiEntry($name, $path);;
-    } elsif (-e "$path/xen.gz") {
-        $xen = copyToKernelsDir(Cwd::abs_path("$path/xen.gz"));
-    }
+sub copyToKernelsDir {
+    my ($path) = @_;
+    return $grubStore->path . substr($path, length("/nix/store")) unless $copyKernels;
+    $path =~ /\/nix\/store\/(.*)/ or die;
+    my $name = $1; $name =~ s/\//-/g;
+    my $dst = "$bootPath/kernels/$name";
+    atomicCopy($path, $dst);
+    $copied{$dst} = 1;
+    return prefixGrubDevPath("kernels/$name");
+}
 
-    my $kernel = copyToKernelsDir(Cwd::abs_path("$path/kernel"));
-    my $initrd = copyToKernelsDir(Cwd::abs_path("$path/initrd"));
-    if ($extraInitrd) {
-        $initrd .= " " .$extraInitrdPath->path;
+sub createXenEfiDirectory {
+    my ($path) = @_;
+
+    # Construct directory name from the profile/generation hash
+    my $systemPath = Cwd::abs_path($path); ($systemPath) = $systemPath =~ m/\/nix\/store\/(.*)/g; $systemPath =~ s/\//-/g;
+    my $systemHash = (split /-/, $systemPath)[0];
+    my $xenDirSubpath = "kernels/$systemHash-xenEfi";
+    my $xenDir = "$bootPath/$xenDirSubpath";
+
+    # Ensure the directory exists
+    if (! -e $xenDir) {
+        mkdir $xenDir or die "cannot create Xen EFI directory $xenDir\n";
     }
+    $copied{$xenDir} = 1;
 
-    # FIXME: $confName
+    return $xenDirSubpath;
+}
+
+sub addEntry {
+    my ($name, $path) = @_;
+    return unless -e "$path/kernel" && -e "$path/initrd";
 
     my $kernelParams =
         "systemConfig=" . Cwd::abs_path($path) . " " .
         "init=" . Cwd::abs_path("$path/init") . " " .
         readFile("$path/kernel-params");
 
+    my $entry = undef;
+    unless (-e "$path/xen.gz" || -e "$path/xen.efi") {
+        # Construct the grub commands used to boot to Linux directly
+        my $kernel = copyToKernelsDir(Cwd::abs_path("$path/kernel"));
+        my $initrd = copyToKernelsDir(Cwd::abs_path("$path/initrd"));
+
+        $entry .= "  " . ($grubVersion == 1 ? "kernel" : "linux") . " $kernel $kernelParams\n";
+        $entry .= "  initrd $initrd\n";
+    } else {
+        # Construct the grub commands used to boot to Linux under Xen
+        my $xenParams = -e "$path/xen-params" ? readFile("$path/xen-params") : "";
+
+        if (($efiTarget eq "only" || $efiTarget eq "both") && -e "$path/xen.efi" && -e "$path/xen.gz") {
+            unless ($copyKernels) {
+                die "config.boot.loader.grub.copyKernels must be true in order to make use of Xen under EFI";
+            }
+
+            # Create a unique boot subdirectory to hold the Xen EFI binary,
+            # configuration file, kernel, and initrd
+            my $xenDirSubpath = createXenEfiDirectory($path);
+
+            # Copy xen.efi, xen.cfg, the kernel, and the initrd into place, with the correct names
+            my $xenEfi = copyStoreFileToBootLocation(Cwd::abs_path("$path/xen.efi"), $xenDirSubpath, "xen.efi");
+            my $xenCfg = copyStoreFileToBootLocation(Cwd::abs_path("$path/xen.cfg"), $xenDirSubpath, "xen.cfg");
+            my $kernel = copyStoreFileToBootLocation(Cwd::abs_path("$path/kernel"), $xenDirSubpath, "kernel");
+            my $initrd = copyStoreFileToBootLocation(Cwd::abs_path("$path/initrd"), $xenDirSubpath, "initrd");
+
+            if ($efiTarget eq "only") {
+                # EFI-only Xen booting
+                $entry .= "  chainloader $xenEfi\n";
+            } else {
+                # BIOS + EFI Xen booting
+                my $xen = copyStoreFileToBootLocation(Cwd::abs_path("$path/xen.gz"), $xenDirSubpath, "xen.gz");
+
+                $entry .= "  if [ \"\${grub_platform}\" = \"efi\" ]; then\n";
+                $entry .= "    chainloader $xenEfi\n";
+                $entry .= "  else\n";
+                $entry .= "    multiboot $xen $xenParams\n";
+                $entry .= "    module $kernel $kernelParams\n";
+                $entry .= "    module $initrd\n";
+                $entry .= "  fi\n";
+            }
+        } elsif (-e "$path/xen.gz") {
+            # BIOS-only Xen booting
+            my $xen = copyToKernelsDir(Cwd::abs_path("$path/xen.gz"));
+            my $kernel = copyToKernelsDir(Cwd::abs_path("$path/kernel"));
+            my $initrd = copyToKernelsDir(Cwd::abs_path("$path/initrd"));
+            $entry .= "  " . ($grubVersion == 1 ? "kernel" : "multiboot") . " $xen $xenParams\n";
+            $entry .= "  module $kernel $kernelParams\n";
+            $entry .= "  module $initrd\n";
+        }
+    }
+    # Build the full menu entry
     if ($grubVersion == 1) {
         $conf .= "title $name\n";
         $conf .= "  $extraPerEntryConfig\n" if $extraPerEntryConfig;
-        $conf .= "  kernel $xen $xenParams\n" if $xen;
-        $conf .= "  " . ($xen ? "module" : "kernel") . " $kernel $kernelParams\n";
-        $conf .= "  " . ($xen ? "module" : "initrd") . " $initrd\n\n";
+        $conf .= $entry . "\n";
     } else {
         $conf .= "menuentry \"$name\" {\n";
         $conf .= $grubBoot->search . "\n";
-        if ($copyKernels == 0) {
+        unless ($copyKernels) {
             $conf .= $grubStore->search . "\n";
         }
         if ($extraInitrd) {
             $conf .= $extraInitrdPath->search . "\n";
         }
         $conf .= "  $extraPerEntryConfig\n" if $extraPerEntryConfig;
-        $conf .= "  multiboot $xen $xenParams\n" if $xen;
-        $conf .= "  " . ($xen ? "module" : "linux") . " $kernel $kernelParams\n";
-        $conf .= "  " . ($xen ? "module" : "initrd") . " $initrd\n";
+        $conf .= $entry;
         $conf .= "}\n\n";
     }
 }
 
-sub setupXenEfiEntry {
-    my ($name, $path) = @_;
-    if ($copyKernels == 0) {
-      die "config.boot.loader.grub.copyKernels currently must be true in order to make use of Xen under EFI"
-    }
-
-    # Determine directory name from xen.efi hash, and create the dir
-    my $systemPath = Cwd::abs_path($path); ($systemPath) = $systemPath =~ m/\/nix\/store\/(.*)/g; $systemPath =~ s/\//-/g;
-    my $systemHash = (split /-/, $systemPath)[0];
-    my $xenDirName = "kernels/$systemHash-xenEfi";
-    my $xenDir = "$bootPath/$xenDirName";
-    if (! -e $xenDir) {
-        mkdir $xenDir or die "cannot create Xen EFI directory $xenDir\n";
-    }
-    $copied{$xenDir} = 1;
-
-    # Copy xen.efi, xen.cfg, the kernel, and the initrd into place, with the correct names
-    my $xenEfi = copyStoreFileToBootLocation(Cwd::abs_path("$path/xen.efi"), $xenDirName, "xen.efi");
-    my $xenCfg = copyStoreFileToBootLocation(Cwd::abs_path("$path/xen.cfg"), $xenDirName, "xen.cfg");
-    my $kernel = copyStoreFileToBootLocation(Cwd::abs_path("$path/kernel"), $xenDirName, "kernel");
-    my $initrd = copyStoreFileToBootLocation(Cwd::abs_path("$path/initrd"), $xenDirName, "initrd");
-
-    # Setup grub menuentry
-    # my $xenEfiGrubLocation = ($grubBoot->path eq "/" ? "" : $grubBoot->path) . "/$xenDirName/xen.efi";
-    $conf .= "menuentry \"$name\" {\n";
-    $conf .= $grubBoot->search . "\n";
-    if ($extraInitrd) {
-        $conf .= $extraInitrdPath->search . "\n";
-    }
-    $conf .= "  $extraPerEntryConfig\n" if $extraPerEntryConfig;
-    $conf .= "  chainloader /$xenDirName/xen.efi\n";
-    $conf .= "}\n\n";
-}
-
-
 # Add default entries.
 $conf .= "$extraEntries\n" if $extraEntriesBeforeNixOS;
 
@@ -565,8 +589,6 @@ sub getEfiTarget {
     }
 }
 
-my $efiTarget = getEfiTarget();
-
 # Append entries detected by os-prober
 if (get("useOSProber") eq "true") {
     my $targetpackage = ($efiTarget eq "no") ? $grub : $grubEfi;
