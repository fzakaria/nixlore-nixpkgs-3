From: "dwars-loeper" <dwars-loeper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix dependency sytem breaks perl
Date: Sun, 10 May 2015 23:01:12 +0000
Message-ID: <7800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7800
X-GitHub-Login: dwars-loeper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get perl's @INC with /nix/store/py2az85s8vfbi26pc9mxcp2q2686gkiv-perl-5.20.1/lib/perl5/site_perl/5.20.1(/x86_64-linux-thread-multi)

But when I install modules they all get linked into .nix-profile/lib/perl5/site_perl/5.20.1(/x86_64-linux-thread-multi) which points to /nix/store/0bkf101vlcdgxfalz7b01xmargrymy2z-user-environment/lib/perl5/site_perl/5.20.1(/x86_64-linux-thread-multi)

I am sympathetic to the fact that perl does not depend on the modules installed later, hence can't know about them.  But the perverse effect is that any cron-job or other environment starting perl must export PERL5LIB or use -I to extend the search-path.

My crude solution would be to install perl to such a path /nix/store/py2az85s8vfbi26pc9mxcp2q2686gkiv-perl-5.20.1/././/lib/perl5/5.20.1, artificially extended to to be as long as xxx-user-environment.  Then each user env would have a copy of bin/perl and CORE/libperl.so, where the path gets substituted in the binary (harmless because the string lengths are identical).

A more elegant solution would be to split libperl.so into a tiny @INC setter, that then loads the original one.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7800
