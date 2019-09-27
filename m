From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] nixos-option C++ rewrite with --all
Date: Fri, 27 Sep 2019 16:30:01 +0000
Message-ID: <68193.rc329154697@nixpkgs.nixlore.dev>
In-Reply-To: <68193.rc322355192@nixpkgs.nixlore.dev>
References: <68193@nixpkgs.nixlore.dev> <68193.rc322355192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68193#discussion_r329154697
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-option/nixos-option.cc b/nixos/modules/installer/tools/nixos-option/nixos-option.cc
> @@ -0,0 +1,599 @@
> [...]
> +            // in the list or attribute set that doesn't name an option -- the "root" in "users.users.root.name".
> +        } else if (v.type != tAttrs) {
> +            throw Error("attribute '%s' in path '%s' attempts to index a value that should be a set but is %s", attr,
> +                        path, showType(v));
> +        } else {
> +            auto const & next = v.attrs->find(ctx->state->symbols.create(attr));
> +            if (next == v.attrs->end()) {
> +                throw Error("attribute '%s' in path '%s' not found", attr, path);

Seems to be fixed in the current version, thanks!
