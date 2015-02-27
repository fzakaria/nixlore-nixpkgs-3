From: "fmap" <fmap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-ng: 'amazonkaEnv' is broken
Date: Fri, 27 Feb 2015 11:45:35 +0000
Message-ID: <6584.c76382807@nixpkgs.nixlore.dev>
In-Reply-To: <6584@nixpkgs.nixlore.dev>
References: <6584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6584#issuecomment-76382807
X-GitHub-Login: fmap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given this minimal arrangement:

Or more trivially:
```
% nix-shell '<nixpkgs>' -A haskellngPackages.amazonka.env 
these derivations will be built:
  /nix/store/w7hsvgn7gkcv2l3bynm0h1a4sm5vab9i-ghc-7.8.4.drv
building path(s) ‘/nix/store/p07zqz3y3y3b4h1kci1471wlj2wkm12n-ghc-7.8.4’
collision between `/nix/store/d2hs4w7hhf7kj9c61q78w8b0z73zm5f1-ghc-7.8.4/lib/ghc-7.8.4/directory-1.2.1.0/libHSdirectory-1.2.1.0-ghc7.8.4.so' and `/nix/store/vir49a9c5znyq42nw27nqsfs84vmbcr0-haskell-directory-1.2.1.0/lib/ghc-7.8.4/directory-1.2.1.0/libHSdirectory-1.2.1.0-ghc7.8.4.so' at /nix/store/9z6d76pz8rr7gci2n3igh5dqi7ac5xqj-builder.pl line 72.
builder for ‘/nix/store/w7hsvgn7gkcv2l3bynm0h1a4sm5vab9i-ghc-7.8.4.drv’ failed with exit code 2
error: build of ‘/nix/store/w7hsvgn7gkcv2l3bynm0h1a4sm5vab9i-ghc-7.8.4.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```
