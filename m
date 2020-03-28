From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC too big for Hydra (aarch64 ATM)
Date: Sat, 28 Mar 2020 08:22:06 +0000
Message-ID: <66277.c605412856@nixpkgs.nixlore.dev>
In-Reply-To: <66277@nixpkgs.nixlore.dev>
References: <66277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66277#issuecomment-605412856
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're getting worse: binary 8.6.5 is >2G even without docs, so we [can't bootstrap](https://hydra.nixos.org/build/115552693) the newly-default 8.8.3.
```
[vcunat@aarch64:~]$ du -hs /nix/store/lk2562jayhrz47j8xg4sviigq2dc6mpw-ghc-8.6.5-binary/* --apparent-size
4.5K    /nix/store/lk2562jayhrz47j8xg4sviigq2dc6mpw-ghc-8.6.5-binary/bin
2.1G    /nix/store/lk2562jayhrz47j8xg4sviigq2dc6mpw-ghc-8.6.5-binary/lib
58      /nix/store/lk2562jayhrz47j8xg4sviigq2dc6mpw-ghc-8.6.5-binary/nix-support
137M    /nix/store/lk2562jayhrz47j8xg4sviigq2dc6mpw-ghc-8.6.5-binary/share
```
Our [*compiled* ghc865 builds fine](https://hydra.nixos.org/build/115539621), still with the hack that deletes docs to fit under 2G.

EDIT: the compiled 8.8.3 is even bigger:
```
$ du -hs /nix/store/iswjmi7lpi4kmz365idlp6w20qba70rh-ghc-8.8.3/lib --apparent-size
2.3G    /nix/store/iswjmi7lpi4kmz365idlp6w20qba70rh-ghc-8.8.3/lib
```
