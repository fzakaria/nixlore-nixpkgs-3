From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elm packages and toolchain currently broken
Date: Fri, 30 Mar 2018 11:43:56 +0000
Message-ID: <38023.c377507886@nixpkgs.nixlore.dev>
In-Reply-To: <38023@nixpkgs.nixlore.dev>
References: <38023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38023#issuecomment-377507886
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are two isolated failures of ghc packages in the dependency tree of elm:
```
$ nix-build -A haskell.packages.ghc802.indents 
these derivations will be built:
  /nix/store/cjnsxncyrmc2963qn8w742b1s062iskw-indents-0.4.0.1.drv
building '/nix/store/cjnsxncyrmc2963qn8w742b1s062iskw-indents-0.4.0.1.drv'...
...
Configuring indents-0.4.0.1...
Setup: Encountered missing dependencies:
tasty >=0.11 && <0.13
builder for '/nix/store/cjnsxncyrmc2963qn8w742b1s062iskw-indents-0.4.0.1.drv' failed with exit code 1
error: build of '/nix/store/cjnsxncyrmc2963qn8w742b1s062iskw-indents-0.4.0.1.drv' failed
```
```
$ nix-build -A haskell.packages.ghc802.concurrent-output
these derivations will be built:
  /nix/store/y2gx5i6iyavs7fzf993j04rnsx1apqy4-concurrent-output-1.10.5.drv
building '/nix/store/y2gx5i6iyavs7fzf993j04rnsx1apqy4-concurrent-output-1.10.5.drv'...
...
Configuring concurrent-output-1.10.5...
Setup: Encountered missing dependencies:
process >=1.6.0 && <1.7.0
builder for '/nix/store/y2gx5i6iyavs7fzf993j04rnsx1apqy4-concurrent-output-1.10.5.drv' failed with exit code 1
error: build of '/nix/store/y2gx5i6iyavs7fzf993j04rnsx1apqy4-concurrent-output-1.10.5.drv' failed
```
