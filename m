From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: More specific dependencies for arbtt are needed
Date: Tue, 16 Jan 2018 20:02:35 +0000
Message-ID: <33375.c358087070@nixpkgs.nixlore.dev>
In-Reply-To: <33375@nixpkgs.nixlore.dev>
References: <33375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33375#issuecomment-358087070
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I notice that [work is in progress](https://github.com/NixOS/cabal2nix/pull/323) to automate the dependency into the hackage packageset, so this problem should resolve. Until then, and if you bump into something similar another time, here's a quick way to work around it.

```
nix-shell -p 'haskellPackages.arbtt.override (oa: { X11 = haskell.lib.addExtraLibrary haskellPackages.X11 xorg.libXScrnSaver; })'
```
