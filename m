From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc822Binary: propagate llvm dependency
Date: Sat, 28 Mar 2020 07:53:47 +0000
Message-ID: <80355.c605410310@nixpkgs.nixlore.dev>
In-Reply-To: <80355@nixpkgs.nixlore.dev>
References: <80355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80355#issuecomment-605410310
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's bad on Hydra.  ["output limit exceeded"](https://hydra.nixos.org/build/115552693) (reproducibly), ~but I have no idea why.  On the test machine the exact same path isn't too big~
```
vcunat@aarch64 ~> du -hs /nix/store/lk2562jayhrz47j8xg4sviigq2dc6mpw-ghc-8.6.5-binary
727M    /nix/store/lk2562jayhrz47j8xg4sviigq2dc6mpw-ghc-8.6.5-binary
#EDIT:
vcunat@aarch64 ~> du -hs /nix/store/lk2562jayhrz47j8xg4sviigq2dc6mpw-ghc-8.6.5-binary --apparent-size
2.2G    /nix/store/lk2562jayhrz47j8xg4sviigq2dc6mpw-ghc-8.6.5-binary
```
~so it doesn't look the same as issue #66277~ &ndash; and BTW [compiled ghc865 builds fine](https://hydra.nixos.org/build/115539621) (still with the hack that deletes docs to fit under 2G).
