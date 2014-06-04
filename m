From: "pjotrp" <pjotrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not figure out user name in building nix itself (1.6.1 and 1.7)
Date: Wed, 04 Jun 2014 13:10:56 +0000
Message-ID: <2825.c45087994@nixpkgs.nixlore.dev>
In-Reply-To: <2825@nixpkgs.nixlore.dev>
References: <2825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2825#issuecomment-45087994
X-GitHub-Login: pjotrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A, it turns out that getpwuid does not work! When the script
``` perl
print "USER=",$ENV{"USER"},"\n" ;
my $userName = getpwuid($<) or die "cannot figure out user name";
print $userName;
```
the system perl gives
``` sh
 which perl
  /usr/bin/perl
perl test.pl 
USER=pprins
pprins
```
The Nix perl gives
```
/home/cog/pprins/nix/store/frw0x52dp8qf2z2i5byiz819p4xpazm0-perl-5.16.3/bin/perl -w -I/home/cog/pprins/nix/store/px1dmm1k4abpzdngm4f7grqi33az00h4-nix-1.6.1/lib/perl5/site_perl/5.16.3/x86_64-linux-thread-multi -I/home/cog/pprins/nix/store/ar8qndxzsrvakmd1nsmy95xmkmzdq5g2-perl-DBI-1.631/lib/perl5/site_perl -I/home/cog/pprins/nix/store/rna6d74w6yva763b0qczx62662vrkf0r-perl-DBD-SQLite-1.42/lib/perl5/site_perl -I/home/cog/pprins/nix/store/hpz421svd4qknlhvky8z4p2c5hlldi6s-perl-WWW-Curl-4.17/lib/perl5/site_perl test.pl 

USER=pprins
cannot figure out user name at test.pl line 4.
```
No wonder nix-channel and friends start balking.

Anything to do with Nix-no-root?
