From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 11:39:41 +0000
Message-ID: <553364.rc4585245298@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4585245298
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116113941.TA3qnpcj3eX_YeyAU9fzU0IRGJPrzx9gYo0e_CTtr5Q@z>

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

`internal` / `visible` would raise questions on proper handling across the envisioned use-cases.
if one were to use JSON Schema to basically dump raw nix-y info, one would for example end up with these exposed downstream - even if stock consumers of JSON Schema would not consider these legible.

the result might then be that, ignoring such metadata, visible (if not also 'required'?) form fields would be generated for options that arguably were intended to be internal and not visible.

(HTML for one of course has a notion of hidden form fields - but then what downstream consumers, using what documented way of communicating this metadata, would be programming against that to get these reflected that way? are we prioritizing only such hypothetical consumers customized around how nix-specific metadata is exposed here, or will we default to or at least allow a way that actually makes for sensible default JSON Schema outputs?)
