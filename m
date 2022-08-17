From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add further targets to rustc?
Date: Wed, 17 Aug 2022 22:47:04 +0000
Message-ID: <70238.c1218566500@nixpkgs.nixlore.dev>
In-Reply-To: <70238@nixpkgs.nixlore.dev>
References: <70238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70238#issuecomment-1218566500
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fought with this for a long time and then figured out the magic incantation:

```
nix-shell --pure -p cargo -p pkgsCross.stm32.pkgsBuildTarget.rustc --run "cargo build"
```

Replace `stm32` with one of the entries in `lib/systems/examples.nix` (you may need to add `rustc.config` to that entry, or tweak it).

The three important things to note are:

1. `--pure`, in case you have `rustup`-debris strewn about your `$PATH` like I did,
1. `pkgsBuildTarget`
1. you need *both* the cargo *and* the cross-`rustc` in your `$PATH`, so you need *both* of them in your `-p` argument to `nix-shell.

The nixpkgs-built cross-`cargo` doesn't hold a reference to the cross-`rustc`.  After thinking about this a lot it makes sense and is probably the only way it can be done, but it's really not obvious.  Likewise, the native-`cargo` that nixpkgs builds has *no knowledge* of what targets are installed -- **this is totally different from how the `rustup`-`cargo` works.**  Again, doing it differently would be pretty antithetical to the "nix way", but it isn't obvious until you think about it for a bit.

All of this really should be in the nixpkgs manual somewhere.

> Related: #95542

Just to be clear, that adds custom targets to `buildRustPackage`.  It doesn't help if you want a `cargo` that can be invoked from `nix-shell`, from `bash` or from anywhere else outside of a nix derivation.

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

I don't think this works anymore.
