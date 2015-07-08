From: "Thomas Strobel" <ts468@cam.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] HOTFIX: Do not allow GRUB re-installs at the moment!
Date: Wed, 08 Jul 2015 17:19:43 +0000
Message-ID: <8710.patch.27fb1103b6b2@nixpkgs.nixlore.dev>
In-Reply-To: <8710@nixpkgs.nixlore.dev>
References: <8710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8710/commits/27fb1103b6b2e237e0f6507cbed8205480a07aa0
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/loader/grub/install-grub.pl | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
index 34bff727b73a..0cceb2049b80 100644
--- a/nixos/modules/system/boot/loader/grub/install-grub.pl
+++ b/nixos/modules/system/boot/loader/grub/install-grub.pl
@@ -511,6 +511,12 @@ my $requireNewInstall = $devicesDiffer || $nameDiffer || $versionDiffer || $efiD
 my $tmpDir = File::Temp::tempdir(CLEANUP => 1) or die "Failed to create temporary space";
 symlink "$bootPath", "$tmpDir/boot" or die "Failed to symlink $tmpDir/boot";
 
+# HOTFIX: Do not install GRUB for now.
+if ($requireNewInstall != 0) {
+    die "You do not want to instal the GRUB at the moment. Something is broken and it will break your system!\n";
+}
+
+
 # install non-EFI GRUB
 if (($requireNewInstall != 0) && ($efiTarget eq "no" || $efiTarget eq "both")) {
     foreach my $dev (@deviceTargets) {
