From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Carnix: 0.7.2 -> 0.8.10
Date: Sat, 19 May 2018 14:15:26 +0000
Message-ID: <40587.c390407847@nixpkgs.nixlore.dev>
In-Reply-To: <40587@nixpkgs.nixlore.dev>
References: <40587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40587#issuecomment-390407847
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change looks pretty good to me. The split makes sense.

First of all how do we plan to maintain our `crates-io.nix` package set?
Have you tested how large the full set would be?

Here a notes regarding the `carnix` command:

- the `carnix nix` subcommand could become a verb like `generate-nix` or `update-nix` or just `generate` so it is more clear what it does
- `carnix build` currently returns:
```
thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: Error(Io(Os { code: 2, kind: NotFound, message: "No such file or directory" }), State { next_error: None, backtrace: None })', libcore/result.rs:945:5
note: Run with `RUST_BACKTRACE=1` for a backtrace.
```
if `cargo` is missing. Not adding cargo to $PATH is fine since it allows to switch between rust from nixpkgs and the rust overlay. However the error message could be more clear what is actually missing.

Is it possible to include help messages on subcommand level?
```console
$ carnix --help
carnix 0.8.5
pmeunier <pe@pijul.org>
Generate a nix derivation set from a cargo registry
USAGE:
    carnix [SUBCOMMAND]
FLAGS:
    -h, --help       Prints help information
    -V, --version    Prints version information
SUBCOMMANDS:
    build       Build project in current directory
    help        Prints this message or the help of the given subcommand(s)
    generate Generate nix expression
    run          
```
`carnix run` is currently doing the same as `carnix build`?

Finally it would be great when `doc/languages-frameworks/rust.section.md` would be also updated to incorporate this change.
