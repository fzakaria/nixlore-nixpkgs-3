From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 11:42:00 +0000
Message-ID: <553364.rc4585266036@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.b8604bf5f45c@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.b8604bf5f45c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4585266036
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116114200.zvFKzgfKg9FehHqdUtwAbhWoAPrtSHftrOMuE5b9_Q0@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +        referenced = [ desc ];
> +        defs = { };
> +      }
> +    else
>        let
> -        name = showOption opt.loc;
> -        visible = opt.visible or true;
> -        docOption = {

is behavior of existing functions preserved here? if so, how did you verify this, and otherwise, are these changes breaking, and if so how are we informing consumers of these?
