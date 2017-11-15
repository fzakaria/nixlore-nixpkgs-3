From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Really obscure rust crash when compiling seemingly innocent library
Date: Wed, 15 Nov 2017 02:31:21 +0000
Message-ID: <27370.c344466839@nixpkgs.nixlore.dev>
In-Reply-To: <27370@nixpkgs.nixlore.dev>
References: <27370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27370#issuecomment-344466839
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the log for building firefox on macosx in case it helps:

```
checking for libffi > 3.0.9... yes
checking MOZ_FFI_CFLAGS... -I/nix/store/n0sxvxbwzbvjgnxb06cyigacmp5ks839-libffi-3.2.1-dev/include
checking MOZ_FFI_LIBS... -L/nix/store/k7mzh64lsrhydzl8ky1bmg002fx2qav7-libffi-3.2.1/lib -lffi
checking for rustc... /nix/store/qhv9ddgwpn3zsjy33awk7zxg2jq2p5cb-rustc-1.20.0/bin/rustc
checking for cargo... /nix/store/zb0wswwdxynpsjjpmdqrx3k2zisichfc-cargo-0.22.0/bin/cargo
checking rustc version... 1.20.0
checking cargo version... 0.22.0
DEBUG: Executing: `/nix/store/qhv9ddgwpn3zsjy33awk7zxg2jq2p5cb-rustc-1.20.0/bin/rustc --crate-type staticlib --target=x86_64-apple-darwin -o /private/tmp/nix-build-firefox-unwrapped-56.0.2.drv-0/conftestYbTD_w.rlib /private/tmp/nix-build-firefox-unwrapped-56.0.2.drv-0/conftestbt9Rry.rs`
DEBUG: The command returned non-zero exit status 101.
DEBUG: Its error output was:
DEBUG: | error: failed to build archive: bad archive: truncated or malformed archive (offset to next archive member past the end of the archive after member std-6227198845c1feb5.0.bytecode.deflate)
DEBUG: |
ERROR: Cannot compile for x86_64-apple-darwin17.3.0 with /nix/store/qhv9ddgwpn3zsjy33awk7zxg2jq2p5cb-rustc-1.20.0/bin/rustc
The target may be unsupported, or you may not have
a rust std library for that target installed. Try:

  rustup target add x86_64-apple-darwin

builder for '/nix/store/w0sbrgpljm7cl27jmbkpg025nrggy9xs-firefox-unwrapped-56.0.2.drv' failed with exit code 1
cannot build derivation '/nix/store/if4y6jaf9mjlgla2z92s1cdxxn346xx0-firefox-56.0.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/if4y6jaf9mjlgla2z92s1cdxxn346xx0-firefox-56.0.2.drv' failed
```
