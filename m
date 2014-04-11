From: "Alexander Kjeldaas" <ak@formalprivacy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Unbreak symlinks in initrd.
Date: Fri, 11 Apr 2014 22:11:52 +0000
Message-ID: <2212.patch.8d7b797f281c@nixpkgs.nixlore.dev>
In-Reply-To: <2212@nixpkgs.nixlore.dev>
References: <2212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2212/commits/8d7b797f281c6e3e27aed768cfd1d35fa436d0d9
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/kernel/cpio-clean.pl | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/build-support/kernel/cpio-clean.pl b/pkgs/build-support/kernel/cpio-clean.pl
index de38dee49f0d..58be957301cf 100644
--- a/pkgs/build-support/kernel/cpio-clean.pl
+++ b/pkgs/build-support/kernel/cpio-clean.pl
@@ -8,12 +8,8 @@ use Archive::Cpio;
 
 my $cpio = Archive::Cpio->new;
 my $IN = \*STDIN;
-my $ino = 1;
 $cpio->read_with_handler($IN, sub {
         my ($e) = @_;
-        $e->{inode} = $ino;
-        $ino++;
-        $e->{nlink} = 1;
         $e->{mtime} = 1;
 	$cpio->write_one(\*STDOUT, $e);
     });
