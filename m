From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Mon, 09 Sep 2019 17:12:10 +0000
Message-ID: <68193.rc322355850@nixpkgs.nixlore.dev>
In-Reply-To: <68193.patch.1e7985942b4f@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev> <68193.patch.1e7985942b4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#discussion_r322355850
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-option/nixos-option.cc b/nixos/modules/installer/tools/nixos-option/nixos-option.cc
> @@ -0,0 +1,599 @@
> [...]
> +}
> +
> +Value getSubOptions(Context * ctx, Value & option)
> +{
> +    Value getSubOptions =
> +        evaluateValue(ctx, findAlongAttrPath(*ctx->state, "type.getSubOptions", *ctx->autoArgs, option));
> +    if (getSubOptions.type != tLambda) {
> +        throw Error("Option's type.getSubOptions isn't a function");

I'm guessing this is a pretty rare/obscure error, but when it's encountered it would be helpful to know which option (attr path) this applies to.
