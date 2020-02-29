From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hookup: fix build
Date: Sat, 29 Feb 2020 01:11:26 +0000
Message-ID: <81322.c592800413@nixpkgs.nixlore.dev>
In-Reply-To: <81322@nixpkgs.nixlore.dev>
References: <81322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81322#issuecomment-592800413
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 'm trying to fix a bunch of copilot packages and arduino-copilot... i had it working but then i think more things broke. sigh
>
> you could also fix your nixpkgs to before the commit was introduced. Eventually this will stabilize again

i had to add an older version of bimap. i edited the hackage-packages.nix manually to add it but i wanted to test if this was right and couldn't run ./update-nixpkgs. and last time i tried on the newest commit there was something else in addition to bimap that didn't match. :|
```
default-package-overrides:
  # copilot 3.1 needs bimap 0.3.*
  - bimap ==0.3.3
  # pandoc-2.9 does not accept the 0.3 version yet
  - doclayout < 0.3
  # LTS Haskell 14.23
```
