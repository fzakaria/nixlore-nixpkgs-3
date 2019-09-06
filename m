From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Fri, 06 Sep 2019 11:07:52 +0000
Message-ID: <68193.rc321685884@nixpkgs.nixlore.dev>
In-Reply-To: <68193.patch.1e7985942b4f@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev> <68193.patch.1e7985942b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#discussion_r321685884
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-option/nixos-option.cc b/nixos/modules/installer/tools/nixos-option/nixos-option.cc
> @@ -0,0 +1,588 @@
> [...]
> +    }
> +    if (isOption(ctx, v) && !last_attribute) {
> +      Value getSubOptions = evaluateValue(
> +          ctx, findAlongAttrPath(*ctx->state, "type.getSubOptions",
> +                                 *ctx->autoArgs, v));
> +      if (getSubOptions.type != tLambda) {
> +        throw Error("Option's type.getSubOptions isn't a function at '" + attr +
> +                    "' in path '" + path + "'");

Please use format strings instead of concatenation, e.g.
```
throw Error("option's 'type.getSubOptions' is not a function at '%s' in path '%s'", attr, path);
```
