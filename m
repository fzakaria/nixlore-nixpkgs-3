From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.options: add `optionToDoc`
Date: Tue, 29 Dec 2026 02:29:31 +0000
Message-ID: <553364.rc5081179690@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4584731192@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4584731192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5081179690
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229022931.iiKMFBX_KQkEQ2kL7b22R69volJvN0sddvCTOARY2xo@z>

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

yeah true, `package` and `path` don't round-trip cleanly through json without extra glue on the consumer side (and we already leave `functionTo` unconstrained `{}` for the same reason). mapping `lines`/`path`/`package` to `string` is a best-effort fallback rather than claiming stock form output directly evaluates back to nix - maybe we should document that limitation explicitly (or leave `package` unconstrained like `functionTo`?)
