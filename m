From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.options: add `optionToDoc`
Date: Fri, 01 Jan 2027 14:04:54 +0000
Message-ID: <553364.rc5116930298@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4580351197@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4580351197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5116930298
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101140454.ZASIupHuPVBZ4Kzx6wRpMpmJA1PLlrtN7XP8u1Lg9Y8@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,459 @@ rec {
> [...]
> +                type = "integer";
> +              }
> +              // optionalAttrs (all isBool vals) {
> +                type = "boolean";
> +              }
>              )
> +          else if name == "nullor" then
> +            combineAnyOf [

yeah, feel free to explicitly out-scope merging at the PR description - tho `nullOr` may be more lower-hanging fruit.

(fwiw those branches probably could be merged for AND semantics, in which case their intersection would end up a non-validating type. iirc JSON Schema had a way to express that, like say 'false'.)
