From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc: manpages missing
Date: Thu, 15 Nov 2018 22:55:12 +0000
Message-ID: <50325.c439220275@nixpkgs.nixlore.dev>
In-Reply-To: <50325@nixpkgs.nixlore.dev>
References: <50325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50325#issuecomment-439220275
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently it is in `data`:

```
nix-shell -p haskellPackages.pandoc.data --run 'find $buildInputs | grep man1'
/nix/store/aw0rg6zwq8g476899baxf6n4i2inwdqp-pandoc-2.2.1-data/share/ghc-8.4.4/man/man1
/nix/store/aw0rg6zwq8g476899baxf6n4i2inwdqp-pandoc-2.2.1-data/share/ghc-8.4.4/man/man1/pandoc.1
```

It could be moved to the man output instead.
