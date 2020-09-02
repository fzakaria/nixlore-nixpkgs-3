From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 support
Date: Wed, 02 Sep 2020 12:18:59 +0000
Message-ID: <63720.c685695090@nixpkgs.nixlore.dev>
In-Reply-To: <63720@nixpkgs.nixlore.dev>
References: <63720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63720#issuecomment-685695090
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm trying to cross-compile for Raspberry Pi 4 using a x86_64 system:
```
nix build -f channel:nixos-unstable pkgsCross.aarch64-multiplatform.shellcheck
```
This eventually fails with:
```
builder for '/nix/store/8cwh2w6a285v7g6qqj6jm5hr7p18vjdn-QuickCheck-2.13.2-aarch64-unknown-linux-gnu.drv' failed with exit code 1; last 10 log lines:
  integer-gmp-1.0.2.0, pretty-1.1.3.6, template-haskell-2.15.0.0, time-1.9.3,
  transformers-0.5.6.2
  Warning: --source-* options are ignored when --hyperlinked-source is enabled.
  Haddock coverage:
  haddock: panic! (the 'impossible' happened)
    (GHC version 8.8.4 for x86_64-unknown-linux):
         nativeCodeGen: No NCG for ARM64

  Please report this as a GHC bug:  https://www.haskell.org/ghc/reportabug
cannot build derivation '/nix/store/a1akjc98j6fbh0439200whxwmpw50lkn-ShellCheck-0.7.1-aarch64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/a0sy4rnwgjzk2ahpln7nfz5ih5h84cks-shellcheck-0.7.1-aarch64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
[234 built (1 failed), 303 copied (931.8 MiB), 191.5 MiB DL]
error: build of '/nix/store/a0sy4rnwgjzk2ahpln7nfz5ih5h84cks-shellcheck-0.7.1-aarch64-unknown-linux-gnu.drv' failed
```

Any ideas what to do about this?
