From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm for windows cross compiler
Date: Sun, 12 May 2019 03:17:28 +0000
Message-ID: <59865.c491560828@nixpkgs.nixlore.dev>
In-Reply-To: <59865@nixpkgs.nixlore.dev>
References: <59865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59865#issuecomment-491560828
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @matthewbauer I think 8.4.4 did work. But you'll need to make sure that your `hsc2hs` is recent enough. You will need `hsc2hs` with `--via-asm` support for the Win32 package to build.
> > Our ghc is pretty heavily patched, but I believe you'll need at least the `hsc2hs` patch for ghc < 8.6. See https://github.com/input-output-hk/iohk-nix/blob/8a5bc149b4d4cfa8704be62cf1b8755c33e8ec4d/config.nix#L20-L60
>
> @angerman
> It looks like I misspoke on that. We're using the `perf-cross` backend which corresponds to LLVM. Is it safe to use `perf-cross-ncg` for all cross compilation?

for windows/x86_64, yes! We have a proper native code generator (ncg) for x86_64, and the llvm one for x86_64 is buggy anyway.

For targets for which we don't have an ncg (arm, aarch64, ...) the only option is the llvm backend, but I believe the llvm pipeline for those backends is unaffected from the register confusion that can cause subtle bugs on x86_64 with llvm.
