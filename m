From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.options: add `optionToDoc`
Date: Sat, 02 Jan 2027 00:11:05 +0000
Message-ID: <553364.rc5119660591@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc4584731192@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc4584731192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5119660591
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102001105.VnFb6xZujtclZ_gkxdDy5dL-6rigzD6dgCbW9bPKmPw@z>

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

Re: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r5081179690
> maybe we should document that limitation explicitly (or leave `package` unconstrained like `functionTo`?)
