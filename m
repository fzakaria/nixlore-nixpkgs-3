From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.options: add `optionToDoc`
Date: Sat, 02 Jan 2027 11:03:55 +0000
Message-ID: <553364.rc5122053393@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4584731192@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4584731192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5122053393
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102110355.zvE6kixqqJzb0XSBV0EHyuQ6KWACk3T_93qRgkCEAqQ@z>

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

documented the `lines`/`path`/`package` -> `string` (`functionTo` -> `{}`) fallback in 5d2434f442f9999511d7f901ca74e5cfd55491fe

leaving any error/unconstrained toggle as a follow-up until a consumer needs it
