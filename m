From: "boxofrox" <boxofrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Mon, 20 Nov 2017 17:57:14 +0000
Message-ID: <31150.rc152064982@nixpkgs.nixlore.dev>
In-Reply-To: <31150.patch.f84ad3417f76@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.patch.f84ad3417f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r152064982
X-GitHub-Login: boxofrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.md b/doc/languages-frameworks/rust.md
> @@ -57,6 +57,85 @@ checksum can be then take from the failed build.
> [...]
> +
> +    $ cargo new hello
> +    $ cd hello
> +    $ cargo build
> +     Compiling hello v0.1.0 (file:///tmp/hello)
> +      Finished dev [unoptimized + debuginfo] target(s) in 0.20 secs
> +    $ carnix -o hello.nix --src ./. Cargo.lock
> +    $ nix-build hello.nix

`nix-build hello.nix` no longer works, since carnix replaced the `with import <nixpkgs>{};` preamble.

Also, this command would build all crates in `hello.nix` which might lead to errors if, for example, a crate like *redox_syscall* is pulled in as a conditional dependency of the *time* crate for the Redox-OS platform when building on Linux or any platform that is not Redox-OS.

i.e.
```
let
  ...
in
  ...
  redox_syscall_0_1_18 = redox_syscall_0_1_18_ {};
  time_0_1_37 = time_0_1_37_ {
    dependencies = [ libc_0_2_24 ]
      ++ (if buildPlatform.parsed.kernel.name == "redox" then [ redox_syscall_0_1_18 ] else [])
      ++ (if buildPlatform.parsed.kernel.name == "windows" then [ kernel32_sys_0_2_2 winapi_0_2_8 ] else []);
  };
```
I would recommend an example that kicks off the build by specifying the "root" Rust project only.

e.g.
```
nix-build -E 'let pkgs = import <nixpkgs> {}; in (import ./hello.nix { inherit pkgs }).hello_0_1_0'
```
I think that example expression will work.  Corrections and improvements welcome. :/

Anyway, it'll be subject to change if @Mic92's recommendation to replace `{pkgs}` to improve composability is applied.
