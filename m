From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Rust Cross Compilation (1.32.0)
Date: Mon, 11 Mar 2019 16:51:37 +0000
Message-ID: <56540.c471624656@nixpkgs.nixlore.dev>
In-Reply-To: <56540@nixpkgs.nixlore.dev>
References: <56540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56540#issuecomment-471624656
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure why, maybe @matthewbauer might know, but I get these errors on a lot of rust packages: `ripgrep`, `zola`, etc.
```
/nix/store/hxwlbcm8bbhdacayc90jljcd76w434r0-aarch64-unknown-linux-gnu-binutils-2.31.1/bin/aarch64-unknown-linux-gnu-ld: /nix/store/f6lrlfbg9ddvvw20j6av4ym7hxy6kxx1-rustc-1.32.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libstd-e27907af0047d202.rlib(std-e27907af0047d202.std.3x3nkc5s-cgu.0.rcgu.o): Relocations in generic ELF (EM: 0)
/nix/store/hxwlbcm8bbhdacayc90jljcd76w434r0-aarch64-unknown-linux-gnu-binutils-2.31.1/bin/aarch64-unknown-linux-gnu-ld: /nix/store/f6lrlfbg9ddvvw20j6av4ym7hxy6kxx1-rustc-1.32.0/lib/rustlib/aarch64-unknown-linux-gnu/lib/libstd-e27907af0047d202.rlib: error adding symbols: file in wrong format
          collect2: error: ld returned 1 exit status
```

it seems like `libstd` is in the wrong format, even though `rust` seems to think it's right, (because it placed it in the `aarch64-unknown-linux-gnu` folder). so maybe `rustc` is being build incorrectly.

but the `fd` package seems to build fine, it's the exception however. i believe it's not using the same `libstd` somehow, but i know it's using the same `rustc`

UPDATE: fixed with a weird hack bd45c09c55973f617776be39aa4e324e1c6b15ba dunno what 2 do about that
