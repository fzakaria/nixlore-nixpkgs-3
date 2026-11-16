From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 22:07:12 +0000
Message-ID: <553364.rc4592274154@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4585245298@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4585245298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4592274154
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116220712.mnCkrxUejJ0uaL8O2HPxJ4vYmKj85fSRwXsDbigbFbk@z>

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

`foldOptionSet` subtree traversal respects the module system visibility semantics in that submodules that are not visible are not traversed

`x-internal` and `x-visible` are there for individual option metadata so that documentation generators, form builders, IDEs, etc have the information needed to filter or hide fields as they want which also matches `optionAttrSetToDocList`

fair point about stock consumers seeing them in `properties` / `required` though - maybe `optionToDoc'` should have a flag to filter out internal/invisible options (or omit them by default)?
