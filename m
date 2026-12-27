From: "Berna-L" <Berna-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: iosevka 34.9.2
Date: Sun, 27 Dec 2026 11:47:01 +0000
Message-ID: <607212.c8119549708@nixpkgs.nixlore.dev>
In-Reply-To: <607212@nixpkgs.nixlore.dev>
References: <607212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607212#issuecomment-8119549708
X-GitHub-Login: Berna-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, this hasn't fixed it for me -- to be exact, the message changed.

When using the master branch of nixpkgs for `iosveka`, including on my personal NixOS flake and through `nix shell nixpkgs/master#iosevka` on two different (x64 NixOS) computers, this now errors out with:

```
       last 25 log lines:
       >     IosevkaSS16: { inherits: 'ss16' },
       >     IosevkaTermSS16: { inherits: 'ss16' },
       >     IosevkaFixedSS16: { inherits: 'ss16' },
       >     IosevkaSS17: { inherits: 'ss17' },
       >     IosevkaTermSS17: { inherits: 'ss17' },
       >     IosevkaFixedSS17: { inherits: 'ss17' },
       >     IosevkaSS18: { inherits: 'ss18' },
       >     IosevkaTermSS18: { inherits: 'ss18' },
       >     IosevkaFixedSS18: { inherits: 'ss18' },
       >     IosevkaAile: { design: [Object] },
       >     IosevkaEtoile: { design: [Object], italic: [Object] }
       >   },
       >   ligtionCompositesFromBuildPlan: {},
       >   paramsDir: '/build/source/params',
       >   o: 'dist/Iosevka/TTF-Unhinted/Iosevka-ExtendedThinOblique.ttf',
       >   oCharMap: '.build/TTF/Iosevka/Iosevka-ExtendedThinOblique.charmap.mpz',
       >   oTtfaControls: '.build/TTF/Iosevka/Iosevka-ExtendedThinOblique.ttfa.txt',
       >   cache: {
       >     input: '.build/cache/100000-600000-33840-sans.mpz',
       >     output: '.build/TTF/Iosevka/Iosevka-ExtendedThinOblique.cache.mpz',
       >     freshAgeKey: '7b33de49-8b93-47b7-a013-a18b973f15c5'
       >   }
       > }
       > /nix/store/9vvp8fjajfjvsr57v3d3prhcpj53242y-stdenv-linux/setup: line 1774:   341 Killed                     npm run build --no-update-notifier -- ttf::"$pname" --jCmd=$NIX_BUILD_CORES --verbosity=9
       >        342 Done                       | cat
       For full logs, run:
             nix log /nix/store/52ng74n63g3x79xim7k1wfvhra105lad-Iosevka-34.9.2.drv
```
