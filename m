From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.options: add `optionToDoc`
Date: Sat, 02 Jan 2027 10:08:37 +0000
Message-ID: <553364.rc5121863429@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4584731192@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4584731192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5121863429
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102100837.kuASGuvwGurGHXlKzv4nhM7yWTtSuAb7jWsE2n_txYs@z>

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

if we got limitations we should document them yes.
on leaving them unconstrained, i think it could maybe depend on the targeted use-case.
like, an alternate route here could be even just error on such options, which could match round-tripping expectations - tho admittedly for like the LSP use-case i see what you're getting at with leaving them unconstrained.
as with the other thread then, it could make sense to allow a toggle to specify behavior here, such as to accommodate different use-cases.
