From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.ModuleBuild (a dependency of git) fails to cross-compile
Date: Sun, 27 Aug 2023 17:07:23 +0000
Message-ID: <66741.c1694716403@nixpkgs.nixlore.dev>
In-Reply-To: <66741@nixpkgs.nixlore.dev>
References: <66741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66741#issuecomment-1694716403
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This particular issue has been fixed by #225640, although Git with Perl support still fails due to a different error in `libnet`:
```
Can't load module IO, dynamic loading not available in this perl.
  (You may need to build a new perl executable which either supports
  dynamic loading or has the IO module statically linked into it.)
 at /nix/store/1yicwrwa8izkvf9vpv93wsznx5iq5pf4-perl-armv6l-unknown-linux-gnueabihf-5.38.0/lib/perl5/5.38.0/armv6l-linux/IO/Handle.pm line 268.
Compilation failed in require at /nix/store/1yicwrwa8izkvf9vpv93wsznx5iq5pf4-perl-armv6l-unknown-linux-gnueabihf-5.38.0/lib/perl5/5.38.0/armv6l-linux/IO/Handle.pm line %.
BEGIN failed--compilation aborted at /nix/store/1yicwrwa8izkvf9vpv93wsznx5iq5pf4-perl-armv6l-unknown-linux-gnueabihf-5.38.0/lib/perl5/5.38.0/armv6l-linux/IO/Handle.pm line %.
Compilation failed in require at /nix/store/1yicwrwa8izkvf9vpv93wsznx5iq5pf4-perl-armv6l-unknown-linux-gnueabihf-5.38.0/lib/perl5/5.38.0/armv6l-linux/IO/Seekable.pm line %.
BEGIN failed--compilation aborted at /nix/store/1yicwrwa8izkvf9vpv93wsznx5iq5pf4-perl-armv6l-unknown-linux-gnueabihf-5.38.0/lib/perl5/5.38.0/armv6l-linux/IO/Seekable.pm line %.
Compilation failed in require at /nix/store/1yicwrwa8izkvf9vpv93wsznx5iq5pf4-perl-armv6l-unknown-linux-gnueabihf-5.38.0/lib/perl5/5.38.0/armv6l-linux/IO/File.pm line %.
BEGIN failed--compilation aborted at /nix/store/1yicwrwa8izkvf9vpv93wsznx5iq5pf4-perl-armv6l-unknown-linux-gnueabihf-5.38.0/lib/perl5/5.38.0/armv6l-linux/IO/File.pm line %.
Compilation failed in require at Configure line %.
BEGIN failed--compilation aborted at Configure line %.
Generating a Unix-style Makefile
Writing Makefile for Net
no configure script, doing nothing
building
build flags: SHELL=/nix/store/9b4skch97sv02rwmczbxp1pwg382hv84-bash-5.2-p15/bin/bash
make: *** No rule to make target 'libnet.cfg', needed by 'pm_to_blib'.  Stop.
```
