From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grub installer: remove old kernels before copying new ones
Date: Sat, 27 May 2017 20:32:25 +0000
Message-ID: <26165.patch.e82c96735e84@nixpkgs.nixlore.dev>
In-Reply-To: <26165@nixpkgs.nixlore.dev>
References: <26165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26165/commits/e82c96735e84267a0f87d0cd3ea4710c0f154a4f
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For this, first remember all files that need to be installed.
Then remove all files that are not in the list and copy new ones.
---
 .../system/boot/loader/grub/install-grub.pl   | 45 +++++++++++--------
 1 file changed, 27 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
index 5fcac5c8c6a4..a242b0cb03dd 100644
--- a/nixos/modules/system/boot/loader/grub/install-grub.pl
+++ b/nixos/modules/system/boot/loader/grub/install-grub.pl
@@ -318,7 +318,6 @@ $conf .= "$extraConfig\n";
 $conf .= "\n";
 
 my %copied;
-mkpath("$bootPath/kernels", 0, 0755) if $copyKernels;
 
 sub copyToKernelsDir {
     my ($path) = @_;
@@ -326,15 +325,7 @@ sub copyToKernelsDir {
     $path =~ /\/nix\/store\/(.*)/ or die;
     my $name = $1; $name =~ s/\//-/g;
     my $dst = "$bootPath/kernels/$name";
-    # Don't copy the file if $dst already exists.  This means that we
-    # have to create $dst atomically to prevent partially copied
-    # kernels or initrd if this script is ever interrupted.
-    if (! -e $dst) {
-        my $tmp = "$dst.tmp";
-        copy $path, $tmp or die "cannot copy $path to $tmp\n";
-        rename $tmp, $dst or die "cannot rename $tmp to $dst\n";
-    }
-    $copied{$dst} = 1;
+    $copied{$dst} = $path;
     return $grubBoot->path . "/kernels/$name";
 }
 
@@ -433,6 +424,32 @@ if ($grubVersion == 2) {
     }
 }
 
+
+# Remove obsolete files from $bootPath/kernels.
+foreach my $fn (glob "$bootPath/kernels/*") {
+    if (exists $copied{$fn}) {
+        # Mark the file as already copied.
+        delete $copied{$fn};
+    } else {
+        print STDERR "removing obsolete file $fn\n";
+        unlink $fn;
+    }
+}
+
+
+if ($copyKernels) {
+    mkpath("$bootPath/kernels", 0, 0755);
+
+    while (my ($dst, $path) = each(%copied)) {
+        # We have to create $dst atomically to prevent partially copied kernels
+        # or initrd if this script is ever interrupted.
+        my $tmp = "$dst.tmp";
+        copy $path, $tmp or die "cannot copy $path to $tmp\n";
+        rename $tmp, $dst or die "cannot rename $tmp to $dst\n";
+    }
+}
+
+
 # Run extraPrepareConfig in sh
 if ($extraPrepareConfig ne "") {
   system((get("shell"), "-c", $extraPrepareConfig));
@@ -483,14 +500,6 @@ if (get("useOSProber") eq "true") {
 rename $tmpFile, $confFile or die "cannot rename $tmpFile to $confFile\n";
 
 
-# Remove obsolete files from $bootPath/kernels.
-foreach my $fn (glob "$bootPath/kernels/*") {
-    next if defined $copied{$fn};
-    print STDERR "removing obsolete file $fn\n";
-    unlink $fn;
-}
-
-
 #
 # Install GRUB if the parameters changed from the last time we installed it.
 #
