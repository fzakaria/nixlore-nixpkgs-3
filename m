From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Rust support for vimPlugins.youcompleteme
Date: Tue, 16 Feb 2016 11:59:00 +0000
Message-ID: <12330.c184655193@nixpkgs.nixlore.dev>
In-Reply-To: <12330@nixpkgs.nixlore.dev>
References: <12330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12330#issuecomment-184655193
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer Looks like `racerd` requires the env var `RUST_SRC_PATH` to be set to point at the Rust compiler's sources.

You didn't provide the full output, but I assume the build failed in the check phase?

If so, just add this to `racerd`'s derivation:

```
  preCheck = ''
    export RUST_SRC_PATH="${rustc.src}/src"
  '';
```

Depending on whether the `racerd` binary needs `RUST_SRC_PATH` to be set at runtime (or if it simply delegates to `racer`), it may or may not also be necessary to wrap the `racerd` binary just like in the code below (but replace `racer` with `racerd`):
https://github.com/NixOS/nixpkgs/blob/c3f7b6bcf02cd1490bbe0dfa6baf7c1520e37ca5/pkgs/development/tools/rust/racer/default.nix#L23-L27

If you use `wrapProgram`, make sure `makeWrapper` is in the list of inputs to the derivation.
