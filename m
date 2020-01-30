From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e2fsprogs: allow static build
Date: Thu, 30 Jan 2020 22:31:03 +0000
Message-ID: <74485.rc373229292@nixpkgs.nixlore.dev>
In-Reply-To: <74485.patch.f6ea33023e33@nixpkgs.nixlore.dev>
References: <74485@nixpkgs.nixlore.dev> <74485.patch.f6ea33023e33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74485#discussion_r373229292
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -82,14 +82,15 @@ in {
> [...]
>      static = true;
>      shared = false;
> +    splitStaticOutput = false;
>  
>      # Don’t use new stdenv zlib because
>      # it doesn’t like the --disable-shared flag
>      stdenv = super.stdenv;
> -  }).static;

I just learned that this change accidentally also fixed more severe issues (https://github.com/nh2/static-haskell-nix/issues/73):

`nix-shell -p 'pkgsStatic.zlib.override {}' ` did not work until this commit, it errored:

```
error: attribute 'override' missing, at (string):1:94
```

FYI @malbarbo @dtzWill @matthewbauer

It appears that we must never use `.static` or other split outputs in things like `static.nix` because they are not overridable. (copied from https://github.com/nh2/static-haskell-nix/issues/73#issuecomment-580490912)

---

Also interesting is that `pkgsStatic.zlib` has nonsensical attributes like `cmakeFlags` (even though it does not use cmake) from here in the `make-derivation.nix` case of `lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform)`: https://github.com/nh2/nixpkgs/blob/11aa987ea5b5a593c9ca7a38b391804959f905e5/pkgs/stdenv/generic/make-derivation.nix#L245-L254
