From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Mon, 16 Sep 2019 17:38:00 +0000
Message-ID: <68193.rc324799298@nixpkgs.nixlore.dev>
In-Reply-To: <68193.rc322353903@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev> <68193.rc322353903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#discussion_r324799298
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-option/nixos-option.cc b/nixos/modules/installer/tools/nixos-option/nixos-option.cc
> @@ -0,0 +1,599 @@
> [...]
> +    Strings tokens = parseAttrPath(path);
> +    Value v = ctx->options_root;
> +    for (auto i = tokens.begin(); i != tokens.end(); i++) {
> +        bool last_attribute = std::next(i) == tokens.end();
> +        auto const & attr = *i;
> +        v = evaluateValue(ctx, &v);
> +        if (attr.empty()) {
> +            throw Error("empty attribute name in selection path '%s'", path);

I was following `findAlongAttrPath` in `nix/src/libexpr/attr-path.cc`, which forbids empty attribute names.  Since these should probably agree, I'm leaving this check in.
