From: "clojurians-org" <clojurians-org@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell package & docker is too big: 2.3G
Date: Sat, 29 Sep 2018 08:39:11 +0000
Message-ID: <47504.c425627872@nixpkgs.nixlore.dev>
In-Reply-To: <47504@nixpkgs.nixlore.dev>
References: <47504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47504#issuecomment-425627872
X-GitHub-Login: clojurians-org
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

very strange...
i create empty project, but the nix-store generated 2G file!
```
stack new larluo
cd larluo
cabal2nix . > default.nix
nix-build -E "with import <nixos-unstable> {}; pkgs.haskell.packages.ghc843.callPackage ./default.nix {}"
nix-store --export $(nix-store -qR /nix/store/sv98xf2irgh1mxylplfdz7rffwhis27n-larluo-0.1.0.0)  > a.dat

[larluo@larluo-nixos:~/my-work/larluo]$ ls -l a.dat
-rw-r--r-- 1 larluo users 2075802040 Sep 29 16:35 a.dat



[larluo@larluo-nixos:~/my-work/larluo]$ ls -l $(which stack)
lrwxrwxrwx 1 root root 65 Jan  1  1970 /home/larluo/.nix-profile/bin/stack -> /nix/store/vyh2bdxc5xdbblgsh7vn9pn9k5izz93q-stack-1.7.1/bin/stack

[larluo@larluo-nixos:~/my-work/larluo]$ ls -l $(which nix)
lrwxrwxrwx 1 root root 61 Jan  1  1970 /run/current-system/sw/bin/nix -> /nix/store/j1mjqwvlhfmhpj3nrzap4zb221s2ciqw-nix-2.0.4/bin/nix

```
