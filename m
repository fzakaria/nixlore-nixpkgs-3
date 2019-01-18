From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overlays: (partially) recursive merge
Date: Fri, 18 Jan 2019 11:48:02 +0000
Message-ID: <54266.rc249016273@nixpkgs.nixlore.dev>
In-Reply-To: <54266.rc249014907@nixpkgs.nixlore.dev>
References: <54266@nixpkgs.nixlore.dev> <54266.rc249014907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54266#discussion_r249016273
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

but then we have to define all sets in one place (in that function), right? In my implementation it is possible to hijack anything from overlay, without the need to extend function.

But maybe you can show an example of what you expect that "merge-approve" function should look like
