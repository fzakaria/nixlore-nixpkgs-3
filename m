From: "pjotrp" <pjotrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can not figure out user name in building nix itself (1.6.1 and 1.7)
Date: Wed, 04 Jun 2014 12:35:11 +0000
Message-ID: <2825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2825
X-GitHub-Login: pjotrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to build Nix-1.7 from a bootstrapped (non-root) nix build from this script

https://github.com/pjotrp/nix-no-root/blob/master/scripts/nix-bootstrap-home.sh

and after running the command from a checkout nixpkgs repo:

/home/cog/pprins/nix-boot/bin/nix-env -f nixpkgs/ -iA nix

(...)
```
++ nix-build dependencies.nix -o /var/tmp/nix-build-nix-1.7.drv-0/nix-1.7/tests/test-tmp/
result
  download-from-binary-cache.pl: cannot figure out user name at /home/cog/pprins/nix/stor
e/zcldwb80nnxy054a2zzfzksplygyz4db-nix-1.7/libexec/nix/substituters/download-from-binary-
cache.pl line 43.

echo $USER
  pprins
```
There is no USER in env-vars.

Same error with nix-1.6.1:

download-from-binary-cache.pl: cannot figure out user name at /home/cog/pprins/nix/store/px1dmm1k4abpzdngm4f7grqi33az00h4-nix-1.6.1/libexec/nix/substituters/download-from-binary-cache.pl line 43.
error: substituter `download-from-binary-cache.pl' died unexpectedly

Somehow the Nix based Perl interpreter gets an empty environment. If I add a test file
``` perl
my $userName = getpwuid($<) or die "cannot figure out user name";
print $userName;
```
and run
```
perl test.pl
pprins
```
but, if I use the Nix edition:
```
/home/cog/pprins/nix/store/frw0x52dp8qf2z2i5byiz819p4xpazm0-perl-5.16.3/bin/perl -w -I/home/cog/pprins/nix/store/px1dmm1k4abpzdngm4f7grqi33az00h4-nix-1.6.1/lib/perl5/site_perl/5.16.3/x86_64-linux-thread-multi -I/home/cog/pprins/nix/store/ar8qndxzsrvakmd1nsmy95xmkmzdq5g2-perl-DBI-1.631/lib/perl5/site_perl -I/home/cog/pprins/nix/store/rna6d74w6yva763b0qczx62662vrkf0r-perl-DBD-SQLite-1.42/lib/perl5/site_perl -I/home/cog/pprins/nix/store/hpz421svd4qknlhvky8z4p2c5hlldi6s-perl-WWW-Curl-4.17/lib/perl5/site_perl test.pl 
cannot figure out user name at test.pl line 2.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2825
