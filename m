From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overlays: (partially) recursive merge
Date: Fri, 18 Jan 2019 11:56:01 +0000
Message-ID: <54266.rc249018216@nixpkgs.nixlore.dev>
In-Reply-To: <54266.rc249014907@nixpkgs.nixlore.dev>
References: <54266@nixpkgs.nixlore.dev> <54266.rc249014907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54266#discussion_r249018216
X-GitHub-Login: Mic92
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

I mean something like:

```nix
mergeInOverlays = attrs: attrs // { mergeInOverlays = true; };
mergeUpdate = lhs: rhs:
  # ...
  # this is incorrect because both the value from `lhs` and `rhs` must be checked, 
  # but the idea should be clear.
  if (builtins.isAttrs value && value ? mergeInOverlays)
  # ...

python2Packages = mergeInOverlays python2.pkgs;
```
