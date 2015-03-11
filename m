From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TexLive's updmap fails with "can't locate TeXLive/TMUtils.pm" in @INC
Date: Wed, 11 Mar 2015 20:57:08 +0000
Message-ID: <6764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6764
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps to reproduce.
- Install `texLiveFull`
- run `updmap`

Exact error message:

```
$ updmap
Can't locate TeXLive/TLUtils.pm in @INC (you may need to install the TeXLive::TLUtils module) (@INC contains:
/nix/store/qxxh0dlc6rzrvi380fhq73rpjsd45v0b-TeXLive-linkdir/tlpkg
/home/sven/.nix-profile/lib/perl5/site_perl/5.20.1/x86_64-linux-thread-multi
/home/sven/.nix-profile/lib/perl5/site_perl/5.20.1
/home/sven/.nix-profile/lib/perl5/site_perl
/nix/var/nix/profiles/default/lib/perl5/site_perl
/run/current-system/sw/lib/perl5/site_perl/5.20.1/x86_64-linux-thread-multi
/run/current-system/sw/lib/perl5/site_perl/5.20.1
/run/current-system/sw/lib/perl5/site_perl
/nix/store/g9ybksy400pfn7fncw8dqfnz6m7fdyrk-perl-5.20.1/lib/perl5/site_perl/5.20.1/x86_64-linux-thread-multi
/nix/store/g9ybksy400pfn7fncw8dqfnz6m7fdyrk-perl-5.20.1/lib/perl5/site_perl/5.20.1
/nix/store/g9ybksy400pfn7fncw8dqfnz6m7fdyrk-perl-5.20.1/lib/perl5/5.20.1/x86_64-linux-thread-multi
/nix/store/g9ybksy400pfn7fncw8dqfnz6m7fdyrk-perl-5.20.1/lib/perl5/5.20.1 .) at
/nix/store/c6hly1c9dqps8h31a6qd26djv2lxfh7f-texlive-core-2014/bin/updmap line 47.
BEGIN failed--compilation aborted at /nix/store/c6hly1c9dqps8h31a6qd26djv2lxfh7f-texlive-core-2014/bin/updmap line 47.
```

Probably `updmap` just needs to be wrapped with the right perl include paths.

Best,
Sven

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6764
