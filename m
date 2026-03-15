From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kraft-invoicing: init at 2.1.0
Date: Sun, 15 Mar 2026 02:47:22 +0000
Message-ID: <492567.rc2936157467@nixpkgs.nixlore.dev>
In-Reply-To: <492567.patch.7c1ea96fd70c@nixpkgs.nixlore.dev>
References: <492567@nixpkgs.nixlore.dev> <492567.patch.7c1ea96fd70c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492567#discussion_r2936157467
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260315024722.dhE5vbDDc41ZFOdCkMMc6kCESQ212OWX-iJ9FJFQi8E@z>

> diff --git a/pkgs/by-name/kr/kraft-invoicing/package.nix b/pkgs/by-name/kr/kraft-invoicing/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  libgit2,
> +  kdePackages,
> +  stdenv,
> +  cmake,
> +}:
> +stdenv.mkDerivation rec {

I think we should use the `finalAttrs` pattern here.

The `finalAttrs` pattern will let you remove the `rec` keyword ([see its implementation in Nix](https://github.com/NixOS/nix/blob/2d1d81114d72ace89ce08cd3bc93f4eb27a2975d/src/libexpr/nixexpr.cc#L121)).

Why is this pattern preferred to `rec` ?

Let's take this simple code example:

```nix
mkDerivation rec {
   foo = 1;
   bar = foo + 1;
}
```

And then `.overrideAttrs(old: { foo = 2; })`, you'll get `{ foo = 2; bar = 2; }` while with `finalAttrs` pattern, it would work correctly because it's a real fixed point.

Let me share a couple of useful links regarding the `finalAttrs` pattern:

1. History: https://discourse.nixos.org/t/avoid-rec-expresions-in-nixpkgs/8293
2. Documentation: https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes
3. Recent examples of implementations: https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aclosed+finalAttrs+pattern+

Feel free to reach out if you need some assistance.
