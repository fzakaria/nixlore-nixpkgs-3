From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine not executing most binaries
Date: Fri, 25 Aug 2017 11:08:52 +0000
Message-ID: <28504.c324889590@nixpkgs.nixlore.dev>
In-Reply-To: <28504@nixpkgs.nixlore.dev>
References: <28504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28504#issuecomment-324889590
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, wineStaging is a version (unstable+patchset).
> And can be built for both 64- and 32-bit.

You caught my post before I edited it. Even still, I was wrong. Looks like the default changes based on architecture.

I have now set override (installing my special package, `wine_`, of course):
```
    wine_ = winePackages.full.override {
      wineRelease = "unstable";
      wineBuild = "wine32";
    };
```
And still get the same problem.

On another note, for my OP, I was using config:
```
  wine = {
    release = "unstable";
    build = "wineWow";
  };
```
but when I switched to overrides for wineWow, I get a new problem:
```
$ /nix/store/9rsimzmxbgprfbi9id57pl1fc5s1jknc-wine-wow-2.14/bin/wine64: not an ELF binary... don't know how to load it
/nix/store/9rsimzmxbgprfbi9id57pl1fc5s1jknc-wine-wow-2.14/bin/wine64: not an ELF binary... don't know how to load it
```

As for testing, I haven't looked for anything optimal, but I'm using Battle.net launcher now, since I'm pretty sure it allows both architectures.
