From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 16 Nov 2026 10:45:13 +0000
Message-ID: <553364.rc4584731192@nixpkgs.nixlore.dev>
In-Reply-To: <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.patch.b220ba6abc34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r4584731192
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116104513.lOaPdCi5SSlks8-oCF-9tIcL9FiqJeor8n39KlxqNoo@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +575,480 @@ rec {
> [...]
> +          else if hasInfix "float" name || hasInfix "number" name then
> +            mkLeaf {
> +              type = "number";
> +            }
> +          else if
> +            hasInfix "str" name
> +            || elem name [
> +              "lines"

these mentioned nix types are not native to JSON, making for another fun challenge: while you could generate a form allowing string input for them, the values that yields will not actually directly validate to the original nix option! as such, one might need to [own](https://git.fediversity.eu/fediversity/module-schema/pulls/48) [the](https://git.fediversity.eu/fediversity/module-schema/pulls/77) [whole](https://git.fediversity.eu/fediversity/nix-module-form/issues/29) [stack](https://git.fediversity.eu/fediversity/fediversity/pulls/1974) in a coordinated fashion to get to a working UX for that use-case, rather than using stock components at any of those steps. and that's just for the form generation use-case - i have not considered how this might work with say the IDE/LSP use-case - and if one were to presume stock components for either of those use-cases, these types might need to just feel upfront here from now.

for such custom stacks, one might need to test the whole thing in unison, rather than design a single underlying component in isolation. once intended use-cases are tested, one may want to document the custom extensions at each layer, as well as what UX degradation to expect (if not how to configure this for use with) with such off-the-shelf components.
