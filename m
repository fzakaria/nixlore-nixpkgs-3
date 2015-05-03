From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package IDs on http://hydra.cryp.to don't seem to match those from nixos.org
Date: Sun, 03 May 2015 20:07:27 +0000
Message-ID: <7679.c98534507@nixpkgs.nixlore.dev>
In-Reply-To: <7679@nixpkgs.nixlore.dev>
References: <7679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7679#issuecomment-98534507
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just done that and got other errors:

```
@nixos ~ > nix-env -f ~/nixpkgs -iA hsDevEnv
installing ‘ghc-7.10.1’
these derivations will be built:
  /nix/store/2hh4d5dnqjfq4wg90v5ai3mfqkai0qcw-ghc-7.10.1.drv
building path(s) ‘/nix/store/i00wl58v70bnag2aj5j508i0lf6zfvgh-ghc-7.10.1’
created 466 symlinks in user environment
Warning: haddock-interfaces: /nix/store/kqa9j6bvhal97vfw53sjj5dvy2vrsf37-haskell-nats-1/share/doc/x86_64-linux-ghc-7.10.1/nats-1/html/nats.haddock doesn't exist or isn't a file
Warning: haddock-html: /nix/store/kqa9j6bvhal97vfw53sjj5dvy2vrsf37-haskell-nats-1/share/doc/x86_64-linux-ghc-7.10.1/nats-1/html doesn't exist or isn't a directory
There are problems in package either-4.3.3.2:
  Warning: haddock-interfaces: /nix/store/vwr4g64m1nh1mqnm4wb9s5zcm0qi8865-haskell-either-4.3.3.2/share/doc/x86_64-linux-ghc-7.10.1/either-4.3.3.2/html/either.haddock doesn't exist or isn't a file
  Warning: haddock-html: /nix/store/vwr4g64m1nh1mqnm4wb9s5zcm0qi8865-haskell-either-4.3.3.2/share/doc/x86_64-linux-ghc-7.10.1/either-4.3.3.2/html doesn't exist or isn't a directory
  dependency "bifunctors-4.2.1-895c19536aa284c03694abfb94c97c84" doesn't exist
  dependency "free-4.11-68423bdb8e335da08e9bde63d43cb522" doesn't exist
There are problems in package pcre-utils-0.1.5:
  dependency "attoparsec-0.12.1.6-831c0c7a08c5644c33559505e600a173" doesn't exist
There are problems in package lens-aeson-1.0.0.3:
  dependency "aeson-0.8.0.2-8d47b4c8e651ddedde5e693b4624c524" doesn't exist
  dependency "attoparsec-0.12.1.6-831c0c7a08c5644c33559505e600a173" doesn't exist
  dependency "lens-4.9.1-af045cfc784edb823c2c5440d0ad65b6" doesn't exist
There are problems in package hlint-1.9.20:
  dependency "haskell-src-exts-1.16.0.1-8cbb4de856866ee3824523427b12ac0b" doesn't exist
  dependency "uniplate-1.6.12-be560a368a761b7bb7a594d7e27c88f1" doesn't exist
There are problems in package stylish-haskell-0.5.13.0:
  dependency "aeson-0.8.0.2-8d47b4c8e651ddedde5e693b4624c524" doesn't exist
  dependency "haskell-src-exts-1.16.0.1-8cbb4de856866ee3824523427b12ac0b" doesn't exist
  dependency "yaml-0.8.11-9a5b255bcf314ab1b565f0a663bade25" doesn't exist
There are problems in package servant-client-0.2.2:
  dependency "aeson-0.8.0.2-8d47b4c8e651ddedde5e693b4624c524" doesn't exist
  dependency "attoparsec-0.12.1.6-831c0c7a08c5644c33559505e600a173" doesn't exist
There are problems in package filecache-0.2.8:
  dependency "lens-4.9.1-af045cfc784edb823c2c5440d0ad65b6" doesn't exist
Warning: haddock-interfaces: /nix/store/7w1cfhcvxk1xs8zngvq7cjlsid6apc28-haskell-hspec-discover-2.1.7/share/doc/x86_64-linux-ghc-7.10.1/hspec-discover-2.1.7/html/hspec-discover.haddock doesn't exist or isn't a file
Warning: haddock-html: /nix/store/7w1cfhcvxk1xs8zngvq7cjlsid6apc28-haskell-hspec-discover-2.1.7/share/doc/x86_64-linux-ghc-7.10.1/hspec-discover-2.1.7/html doesn't exist or isn't a directory
There are problems in package strict-base-types-0.3.0:
  dependency "aeson-0.8.0.2-8d47b4c8e651ddedde5e693b4624c524" doesn't exist
  dependency "bifunctors-4.2.1-895c19536aa284c03694abfb94c97c84" doesn't exist
  dependency "lens-4.9.1-af045cfc784edb823c2c5440d0ad65b6" doesn't exist

The following packages are broken, either because they have a problem
listed above, or because they depend on a broken package.
either-4.3.3.2
pcre-utils-0.1.5
lens-aeson-1.0.0.3
hlint-1.9.20
stylish-haskell-0.5.13.0
servant-client-0.2.2
filecache-0.2.8
strict-base-types-0.3.0
builder for ‘/nix/store/2hh4d5dnqjfq4wg90v5ai3mfqkai0qcw-ghc-7.10.1.drv’ failed with exit code 1
error: build of ‘/nix/store/2hh4d5dnqjfq4wg90v5ai3mfqkai0qcw-ghc-7.10.1.drv’ failed
```

 Are the binary caches incompatible with one another ?
