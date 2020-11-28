From: "TerrorJack" <TerrorJack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal-install can't find ar
Date: Sat, 28 Nov 2020 22:16:57 +0000
Message-ID: <55995.c735297566@nixpkgs.nixlore.dev>
In-Reply-To: <55995@nixpkgs.nixlore.dev>
References: <55995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55995#issuecomment-735297566
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iiuic `cabal` calls `ghc --info` and uses whatever `ar` command specified there, so the real problem is: `ghc` in `nixpkgs` isn't properly built to capture the `ar` executable at its build time.

Run `nix run nixos.ghc -c ghc --info`, and notice

```
,("ar command","ar")
```

which is definitely incorrect. It should be an absolute path pointing into the nix store.

So, the `ghc` build script in `nixpkgs` should be fixed. Just pointing the direction for anyone interested :)
