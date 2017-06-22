From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] erlang: refactor: build packages per Erlang/OTP version.
Date: Thu, 22 Jun 2017 22:49:28 +0000
Message-ID: <26668.rc123639955@nixpkgs.nixlore.dev>
In-Reply-To: <26668.patch.7797e1a1dda6@nixpkgs.nixlore.dev>
References: <26668@nixpkgs.nixlore.dev> <26668.patch.7797e1a1dda6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26668#discussion_r123639955
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
> @@ -1,16 +1,53 @@
> [...]
> +        hex = callPackage ./hex {};
> +        webdriver = callPackage ./webdriver {};
> +
> +        hex2nix = callPackage ../tools/erlang/hex2nix {};
> +        cuter = callPackage ../tools/erlang/cuter {};
> +        relxExe = callPackage ../tools/erlang/relx-exe {};
> +      };
> +in fix' (extends overrides packages)

@gleber For the sake of consistency, you might want to leverage [`makeExtensible`](https://github.com/NixOS/nixpkgs/blob/87b4a91fc4145e04ca028c08754bd144b8d1d02d/lib/fixed-points.nix#L70) here. It's presently used by both the Haskell package sets and `linuxPackages` sets.

The only change you'd need to make is replace this line with:

```
stdenv.lib.makeExtensible (extends overrides packages)
```

You could then remove the `overrides` argument, as you'll then be able to do `beam.packages.erlang.extend (self: super: { /* ... */ })`

Aside from aesthetics, I think there's a growing sentiment that "override" is a little bit overloaded, as it has historically been used to mean two different things:

* overriding the inputs into an expression, and
* overriding the packages within a package set

The use of "overriding" in the latter isn't exactly accurate, anyway -- you often want to "extend" the package set (and overriding can be seen as a subset of that concern). So the hope is that consistently using `.override` for modifying inputs and `.extend` for extending packages sets will make things more intuitive, and having one way of going about it (`lib.makeExtensible`) will ensure that each package set gets it right, for free.

But, I'm not much involved in BEAM in Nixpkgs, so I figured I'd make the suggestion and leave the choice at your discretion :).
