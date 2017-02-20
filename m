From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installer tests fail with random errors
Date: Mon, 20 Feb 2017 18:08:42 +0000
Message-ID: <23020.c281147156@nixpkgs.nixlore.dev>
In-Reply-To: <23020@nixpkgs.nixlore.dev>
References: <23020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23020#issuecomment-281147156
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
...
machine# can't open ./doit.cpp: 24
machine# can't open ./nixpkgs: 24
machine: exit status 0
error: command `sleep 1; cd $(readlink -f $(nix-instantiate --find-file nixpkgs)) && /nix/store/a2p5f0vpzfgd94rqjadkibkkrax71lbr-hack . >&2' unexpectedly succeeded at /nix/store/xw6r66wjxjplk1vidzi1rcv8r1432h3z-nixos-test-driver/lib/perl5/site_perl/Machine.pm line 352, <__ANONIO__> line 380.
```
24 = too many open files, which seems legit. Before a flurry of those errors it opened files successfully which also seems okay.
