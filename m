From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.options: add `optionToDoc`
Date: Fri, 01 Jan 2027 13:58:19 +0000
Message-ID: <553364.rc5116902184@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4585245298@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4585245298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5116902184
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101135819.C6BLu32LfxFbtzWFdXPakwLXc19clECe7XqJ3GdAcek@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +      name = showOption opt.loc;
> +      visible = opt.visible or true;
> +    in
> +    {
> +      description = opt.description or null;
> +      declarations = filter (x: x != unknownModule) opt.declarations;
> +      internal = opt.internal or false;
> +      visible = if isBool visible then visible else visible == "shallow";

> fair point about stock consumers seeing them in properties / required though - maybe optionToDoc' should have a flag to filter out internal/invisible options (or omit them by default)?

maybe yeah.

> submodules that are not visible are not traversed

> x-visible [is] there for individual option metadata so that [things] have the information needed to filter or hide fields as they want

if visible false is skipped, then what distinction is even left there to then still expose in `x-visible`?
