From: "tscholak" <tscholak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC panic on darwin when building the static library of packages that depend on packages that link with libc++
Date: Fri, 06 Sep 2019 12:16:04 +0000
Message-ID: <55848.c528831340@nixpkgs.nixlore.dev>
In-Reply-To: <55848@nixpkgs.nixlore.dev>
References: <55848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55848#issuecomment-528831340
X-GitHub-Login: tscholak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mpickering @basvandijk @stites the renewed interest in this issue was prompted by a very similar GHC panic while building `hasktorch` on Darwin that pulls in a library called `libtorch-ffi` built with the `c++` flag, see (https://github.com/hasktorch/hasktorch/blob/7105e865420037d92d11af69db1ec1ed163d20a9/nix/shared.nix#L105).

the error message is similar, but not exactly identical. have you ever seen this one:
```
ghc: panic! (the 'impossible' happened)
  (GHC version 8.6.5 for x86_64-apple-darwin):
        Data.Binary.Get.runGet at position 8: Invalid magic number "\202\254\186\190\NUL\NUL\NUL\STX"
CallStack (from HasCallStack):
  error, called at libraries/binary/src/Data/Binary/Get.hs:351:5 in binary-0.8.6.0:Data.Binary.Get

Please report this as a GHC bug:  http://www.haskell.org/ghc/reportabug

builder for '/nix/store/bsq4mn07l3rki3zs2a895dvi3lj7nc5c-hasktorch-0.2.0.0.drv' failed with exit code 1
```
note here the difference: the invalid magic number is not `INPUT(-l` but rather `\202\254\186\190\NUL\NUL\NUL\STX`.

thus, while these panics look very much alike, the proposed fix in https://gitlab.haskell.org/ghc/ghc/issues/16130 and the bandaid in https://github.com/NixOS/nixpkgs/pull/56030 don't apply.

PS: how would I find out which library this was caused by?
