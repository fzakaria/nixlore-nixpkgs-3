From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Mon, 17 Aug 2026 02:26:23 +0000
Message-ID: <553364.rc3793474433@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc3792838655@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc3792838655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r3793474433
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260817022623.lTXyqY0IGOSGh1dn8JgDXR09DNpcYMA5V7uXxfodv9w@z>

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -564,66 +564,100 @@ rec {
> [...]
> +            subDocs = if ss != { } then recurse ss else empty;
> +            subVisible = if isBool visible then visible else visible == "transparent";
> +          in
> +          onOption doc (if subVisible then subDocs else empty)
> +        else if isAttrs tree then
> +          onAttrSet recurse tree
> +        else
> +          empty;

done in a07e7ae7932aab6214e0c7685ab365dd1248bdd3
