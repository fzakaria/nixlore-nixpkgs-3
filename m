From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overlays: (partially) recursive merge
Date: Fri, 18 Jan 2019 12:11:55 +0000
Message-ID: <54266.rc249022097@nixpkgs.nixlore.dev>
In-Reply-To: <54266.rc249014907@nixpkgs.nixlore.dev>
References: <54266@nixpkgs.nixlore.dev> <54266.rc249014907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54266#discussion_r249022097
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -63,7 +63,19 @@ rec {
> [...]
>    #             = self: { foo = "foo + "; bar = "bar"; foobar = self.foo + self.bar; }
>    #
> -  extends = f: rattrs: self: let super = rattrs self; in super // f self super;
> +  mergeUpdate = lhs: rhs:
> +    let
> +      merge = name: value:
> +        if builtins.hasAttr name lhs
> +            && (rhs."_merge_${name}" or lhs."_merge_${name}" or false)

Unfortunately it is not possible, because it requires evaluate.of all attributes (we want to know which attributes are sets, and which of those have `mergeInOverlays` sub-attribute).

And some of our attributes rely on tying the knot, so we don't want to evaluate them too soon.

In particular, `wrapBintoolsWith` evaluation relies on `stdenv`, which itself relies on `binutils`, which relies on `wrapBintoolsWith`... I couldn't make it play.
