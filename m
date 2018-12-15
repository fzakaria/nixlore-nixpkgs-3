From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghc: Add `enableDwarf` flag, off by default.
Date: Sat, 15 Dec 2018 21:04:43 +0000
Message-ID: <52255.c447597748@nixpkgs.nixlore.dev>
In-Reply-To: <52255@nixpkgs.nixlore.dev>
References: <52255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-447597748
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer 

> Are ghc binaries built with debugging information by default?

Do you mean in general, or with this PR?

In general, GHC HQ provides bindists in both a normal and a `-dwarf` flavour.

For this PR:

* `--enable-dwarf-unwind` only enables the stack unwinding functionality (printing of the curent stack trace if the program/libraries are compiled with `-g`), currently triggered by either of
  * The GHC [RTS crashing](https://github.com/ghc/ghc/blob/442be690e1ca162e22d632df695c29f90625f33e/rts/RtsMessages.c#L170) (you get a stack trace when `Please report this as a GHC bug` happens in the RTS)
  * if you [send `SIGQUIT`](https://github.com/ghc/ghc/blob/442be690e1ca162e22d632df695c29f90625f33e/rts/posix/Signals.c#L523) to GHC
* we compile all the bundled libraries used by ghc (`base`, `bytestring` etc.) with `-g`, as well as the RTS C code, same as shown [here](https://github.com/bgamari/ghc-utils/blob/9f5a7dc633e567f193027685174736c83ed2520a/rel-eng/bin-release.sh#L182-L188)
  * [ ] but I forgot to put that in (it isn't enabled by by `--enable-dwarf-unwind`), I'll fix that in a moment
* when the above two are done, the final GHC binary itself will have debugging information in, it is not stripped, as the linker that builds it will simply copy all the symbols from all the `.o` files into the binary
  * so if the nix `installPhase` just calls `make install` instead of `make install-strip` (which I think is the case), the GHC binary itself will show a nice stack trace with all info when it crashes _in the RTS_ (as of writing, for GHC itself, only the RTS panic function `rtsFatalInternalErrorFn()` prints a stack trace, Haskell panics don't)
* when GHC is built with `--enable-dwarf-unwind`, you can use the [GHC.ExecutionStack](https://hackage.haskell.org/package/base-4.12.0.0/docs/GHC-ExecutionStack.html) module in your built programs, in particular the `getStackTrace`/`showStackTrace` functions
* An important [note](https://ghc.haskell.org/trac/ghc/wiki/DWARF#OpenIssues) is:
  > While this sort of debugging does not *require* all libraries and RTS to be built with `-g`, it certainly is a very good idea. After all, currently stack unwinding stops at the first closure that doesn't have DWARF information associated with it.
  This is the reason why we want to have `-g` in GHC's bundled libraries, because GHC's bundled libraries (e.g. the version of `bytestring` provided by GHC) are used unless you explicitly add a different version to your GHC package database on top

> How does this interact with cabal's -O1 setting?

Cabal may decide to not pass `-g` to GHC when building things, or to strip away debug symbols at the end of the build.

That is controlled by the `cabal` / `Setup.hs --configure` CLI flags:

```
--enable-executable-stripping / disable-executable-stripping
--enable-library-stripping / disable-library-stripping
--enable-debug-info[=n] / --disable-debug-info
```

This PR is only about providing GHC and its bundled libraries with `-g` and enabling the stack printing functionality; the effort to convince Cabal to produce `haskellPackages` package sets with `-g` is in the other issue https://github.com/NixOS/nixpkgs/issues/51987#issuecomment-447214739 (which needs this PR).

**Edit:** I've added much of this information to a new `Features` section I created on https://ghc.haskell.org/trac/ghc/wiki/DWARF#Features.
