From: "tscholak" <tscholak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC panic on darwin when building the static library of packages that depend on packages that link with libc++
Date: Thu, 05 Sep 2019 17:48:55 +0000
Message-ID: <55848.c528495532@nixpkgs.nixlore.dev>
In-Reply-To: <55848@nixpkgs.nixlore.dev>
References: <55848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55848#issuecomment-528495532
X-GitHub-Login: tscholak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I've encountered this issue again while building `haskellPackages.text-format` (and others that depend on packages built with `extra-libraries: c++` like `double-conversion`, see http://hackage.haskell.org/package/double-conversion-2.0.2.0/src/double-conversion.cabal):
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.6.0, macOS 10.14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.1`
 - channels(tscholak): `"nixpkgs-19.09pre190327.54f385241e6"`
 - channels(root): `"nixpkgs-19.03pre166740.422b6bd489a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

$ nix-build '<nixpkgs>' -A haskellPackages.text-format
these derivations will be built:
  /nix/store/jwy4qln0p2dx30vbky014dp63kj5cqpv-text-format-0.3.2.drv
building '/nix/store/jwy4qln0p2dx30vbky014dp63kj5cqpv-text-format-0.3.2.drv'...
...
ghc: panic! (the 'impossible' happened)
  (GHC version 8.6.3 for x86_64-apple-darwin):
        Data.Binary.Get.runGet at position 8: Invalid magic number "INPUT(-l"
CallStack (from HasCallStack):
  error, called at libraries/binary/src/Data/Binary/Get.hs:351:5 in binary-0.8.6.0:Data.Binary.Get

Please report this as a GHC bug:  http://www.haskell.org/ghc/reportabug

builder for '/nix/store/jwy4qln0p2dx30vbky014dp63kj5cqpv-text-format-0.3.2.drv' failed with exit code 1
error: build of '/nix/store/jwy4qln0p2dx30vbky014dp63kj5cqpv-text-format-0.3.2.drv' failed
```
