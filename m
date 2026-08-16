From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Sun, 16 Aug 2026 21:49:04 +0000
Message-ID: <553364.rc3792901952@nixpkgs.nixlore.dev>
In-Reply-To: <553364.rc3792838655@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev> <553364.rc3792838655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#discussion_r3792901952
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260816214904.WBMg1uZl-jxKTUVAhKz5LTEdvF1gHprjwhGGSapMAsI@z>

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

ok
