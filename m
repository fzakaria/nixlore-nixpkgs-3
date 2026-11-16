From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 11:00:12 +0000
Message-ID: <553364.rc4584878008@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4580351197@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4580351197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4584878008
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116110012.DcFFP6S1QBONTeSy31xw5DsLQ_-u5AoNuErSsH4r7XE@z>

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

other prescriptive keywords in JSON Schema may similarly be subject to such merge semantics, differing on the one hand between widening (`anyOf`), narrowing (`allOf`) and XOR'ing (`oneOf`), but also in the use-case: for validation for one descriptive JSON Schema keywords could likely be ignored, rendering factoring common bits out of the `*Of` construct merely making for a performance optimization, merging similar structures where differences might nested might actually affect UX in the use-case of form generation.

For example, a form user would probably prefer for `max*/min*` `*Length`/`*Items` narrowing/widening to have been handled from the generation side, rather than having to fiddle with dropdowns making them choose among similar inputs for what should otherwise make for identical fields (especially when one of those is typed `null`!) - while for them, the _de_scriptive JSON Schema fields (e.g. `description`) _may_ be of value, potentially _limiting_ how far one might want to factor things out under _that_ use-case.
On the other hand, an LSP auto-complete consumer may prefer for identical example values to already have been deduplicated, which may also imply factoring out common bits upfront.

Further JSON Schema keywords should similarly be subject to potential narrowing/widening processes, tho there may be limitations involved there as well: perhaps a regular expression could be widened to accommodate distinct options - could it similarly be narrowed or XOR'ed, or might we at one point yield and leave a given `*Of` layer intact, documenting how much of this process we managed to tackle for which downstream use-cases so far?
