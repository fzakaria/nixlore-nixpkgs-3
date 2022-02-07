From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add further targets to rustc?
Date: Mon, 07 Feb 2022 03:26:59 +0000
Message-ID: <70238.c1031035777@nixpkgs.nixlore.dev>
In-Reply-To: <70238@nixpkgs.nixlore.dev>
References: <70238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70238#issuecomment-1031035777
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am experimenting with an overlay like
>
> ```
>         (self: super: {
>           rustc = super.rustc.overrideAttrs (old: {
> 	    configureFlags = self.lib.lists.forEach old.configureFlags (flag:
>               if self.lib.strings.hasPrefix "--target=" flag
>               then flag + ",wasm32-unknown-unknown"
>               else flag
>             );
>           });
>         })
> ```
>
> but direct support in `nixpkgs` would indeed be neat.

How to add `nvptx64-nvidia-cuda` ?
This trick does not work, the build of `rustc` fails with
```
Copying stage2 std from stage2 (x86_64-unknown-linux-gnu -> x86_64-unknown-linux-gnu / nvptx64-nvidia-cuda)
error: The argument '--package <SPEC>' was provided more than once, but cannot be used multiple times

USAGE:
    .cargo-wrapped rustdoc --features <FEATURES>... --frozen --jobs <N> --manifest-path <PATH> --package <SPEC> --release --target <TRIPLE>... -Z <FLAG>...

For more information try --help
```
