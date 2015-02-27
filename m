From: "fmap" <fmap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-ng: 'amazonkaEnv' is broken
Date: Fri, 27 Feb 2015 08:24:55 +0000
Message-ID: <6584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6584
X-GitHub-Login: fmap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given this minimal arrangement:

https://gist.github.com/fmap/f8bdc0c731cf9b45763a

`nix-shell` fails citing a collision:

```
% nix-shell 
these derivations will be built:
  /nix/store/b1wy90qsbl77y6679fq69w9c90l2xzv5-ghc-7.8.4.drv
building path(s) ‘/nix/store/hbx5wsd7cghkycfrawc88sbmkx4b9xz8-ghc-7.8.4’
collision between `/nix/store/d2hs4w7hhf7kj9c61q78w8b0z73zm5f1-ghc-7.8.4/lib/ghc-7.8.4/directory-1.2.1.0/libHSdirectory-1.2.1.0-ghc7.8.4.so' and `/nix/store/vir49a9c5znyq42nw27nqsfs84vmbcr0-haskell-directory-1.2.1.0/lib/ghc-7.8.4/directory-1.2.1.0/libHSdirectory-1.2.1.0-ghc7.8.4.so' at /nix/store/9z6d76pz8rr7gci2n3igh5dqi7ac5xqj-builder.pl line 72.
builder for ‘/nix/store/b1wy90qsbl77y6679fq69w9c90l2xzv5-ghc-7.8.4.drv’ failed with exit code 2
error: build of ‘/nix/store/b1wy90qsbl77y6679fq69w9c90l2xzv5-ghc-7.8.4.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
```

Cc: @peti @shlevy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6584
