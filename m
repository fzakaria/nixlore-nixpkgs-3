From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cpio-clean: renumber inodes to make initrd deterministic
Date: Sun, 18 Dec 2016 22:35:42 +0000
Message-ID: <21273.patch.faa50325638c@nixpkgs.nixlore.dev>
In-Reply-To: <21273@nixpkgs.nixlore.dev>
References: <21273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21273/commits/faa50325638c508e48efbfc4cce2b7ff0cefd71c
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taken from
https://github.com/NixOS/nixpkgs/pull/2281/commits/1462666362c05dce2c4d2e2d75c50ee077d96fb0

This allows
```sh
nix-build nixos --check --arg configuration '{ ... }: { }' -A config.system.build.initialRamdisk
```
to succeed.

Note that `cpio --reproducible` (which implies `--renumber-inodes`) in
combination with the previous version of `cpio-clean.pl` also makes the
build deterministic, but `--reproducible` by itself appears
insufficient.  Thus we might as well do the renumbering in perl.
---
 pkgs/build-support/kernel/cpio-clean.pl | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/kernel/cpio-clean.pl b/pkgs/build-support/kernel/cpio-clean.pl
index ddc6435a5a81..459eac9aa175 100644
--- a/pkgs/build-support/kernel/cpio-clean.pl
+++ b/pkgs/build-support/kernel/cpio-clean.pl
@@ -9,8 +9,11 @@ use Archive::Cpio;
 my $cpio = Archive::Cpio->new;
 my $IN = \*STDIN;
 my $ino = 1;
+my %ino_remap = {};
 $cpio->read_with_handler($IN, sub {
         my ($e) = @_;
+        $ino_remap{$e->{inode}} = $ino++ unless exists $ino_remap{$e->{inode}};
+        $e->{inode} = $ino_remap{$e->{inode}};
         $e->{mtime} = 1;
 	$cpio->write_one(\*STDOUT, $e);
     });
