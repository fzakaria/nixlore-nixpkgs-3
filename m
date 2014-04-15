From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/40] Do not set nlink when cleaning cpio archives.
Date: Tue, 15 Apr 2014 14:02:38 +0000
Message-ID: <2281.patch.1462666362c0@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281/commits/1462666362c05dce2c4d2e2d75c50ee077d96fb0
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
