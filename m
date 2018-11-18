From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: staging-next: ghc fails to build
Date: Sun, 18 Nov 2018 19:29:21 +0000
Message-ID: <50569.c439718791@nixpkgs.nixlore.dev>
In-Reply-To: <50569@nixpkgs.nixlore.dev>
References: <50569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50569#issuecomment-439718791
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about this! From nix why-depends:

```
$ nix why-depends -a nixpkgs.ghc nixpkgs.perl
/nix/store/3bnymdg63h6cr994jvfiwiikviv02kan-ghc-8.4.3
╚═══lib/ghc-8.4.3/bin/ghc-split: …#!/nix/store/c5a3d01x5n14f97hr2ni45z39cbqm6hk-perl-5.28.0/bin/perl.my $TARGET…
    lib/ghc-8.4.3/settings: …,. ("perl command", "/nix/store/c5a3d01x5n14f97hr2ni45z39cbqm6hk-perl-5.28.0/bin/perl"),. ("cros…
    => /nix/store/c5a3d01x5n14f97hr2ni45z39cbqm6hk-perl-5.28.0
```

So, it looks like perl should both be a build input and a native build input. Relevant GHC issue is:

https://ghc.haskell.org/trac/ghc/ticket/9832

Anyway, I will open a PR for a fix soon!
