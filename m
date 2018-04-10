From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.16.2 -> 2.17.0
Date: Tue, 10 Apr 2018 17:27:20 +0000
Message-ID: <38636.c380182555@nixpkgs.nixlore.dev>
In-Reply-To: <38636@nixpkgs.nixlore.dev>
References: <38636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38636#issuecomment-380182555
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, was busy with other stuff. I ran into this with `git-add`, but I suspect more of the perl commands might be broken.

```sh
git init /tmp/foo

# Before
nix run -f https://github.com/NixOS/nixpkgs/archive/c78c7645478ba95f8c654ed79e63a6e7f715c82d.tar.gz git -c git -C /tmp/foo add -p
No changes.

# After
nix run -f https://github.com/NixOS/nixpkgs/archive/1cdcc19218a45f460d9e13bc930f271ed81b5fa7.tar.gz git -c git -C /tmp/foo add -p
Can't locate Git.pm in @INC (you may need to install the Git module) (@INC contains: /nix/store/nkcj1l3cbx3p0ahiy2cc7qbl5d8hqwky-git-2.17.0/lib/perl5/site_perl /nix/store/cfffjc7p8fs9psfbkjc4pcajz15vd367-perl-libwww-perl-6.15/lib/perl5/site_perl/5.24.3/darwin-2level /nix/store/cfffjc7p8fs9psfbkjc4pcajz15vd367-perl-libwww-perl-6.15/lib/perl5/site_perl/5.24.3 /nix/store/cfffjc7p8fs9psfbkjc4pcajz15vd367-perl-libwww-perl-6.15/lib/perl5/site_perl /nix/store/amxjz63msjakpy8x77flsv2d6gn5x67k-perl-URI-1.73/lib/perl5/site_perl/5.24.3/darwin-2level /nix/store/amxjz63msjakpy8x77flsv2d6gn5x67k-perl-URI-1.73/lib/perl5/site_perl/5.24.3 /nix/store/amxjz63msjakpy8x77flsv2d6gn5x67k-perl-URI-1.73/lib/perl5/site_perl /nix/store/bvhv30kdbr1kv82jmi0dq3ri7dxy3dp8-perl-TermReadKey-2.37/lib/perl5/site_perl/5.24.3/darwin-2level /nix/store/bvhv30kdbr1kv82jmi0dq3ri7dxy3dp8-perl-TermReadKey-2.37/lib/perl5/site_perl/5.24.3 /nix/store/bvhv30kdbr1kv82jmi0dq3ri7dxy3dp8-perl-TermReadKey-2.37/lib/perl5/site_perl /nix/store/5spv9lcjwyliipv0yqiv5g8vz0g93v8s-perl-5.24.3/lib/perl5/site_perl/5.24.3/darwin-2level /nix/store/5spv9lcjwyliipv0yqiv5g8vz0g93v8s-perl-5.24.3/lib/perl5/site_perl/5.24.3 /nix/store/5spv9lcjwyliipv0yqiv5g8vz0g93v8s-perl-5.24.3/lib/perl5/5.24.3/darwin-2level /nix/store/5spv9lcjwyliipv0yqiv5g8vz0g93v8s-perl-5.24.3/lib/perl5/5.24.3 .) at /nix/store/nkcj1l3cbx3p0ahiy2cc7qbl5d8hqwky-git-2.17.0/libexec/git-core/.git-add--interactive-wrapped line 7.
BEGIN failed--compilation aborted at /nix/store/nkcj1l3cbx3p0ahiy2cc7qbl5d8hqwky-git-2.17.0/libexec/git-core/.git-add--interactive-wrapped line 7.
```
