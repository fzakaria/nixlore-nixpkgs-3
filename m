From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] sequoia-*: use OpenSSL backend for PQC support; sequoia-{wot,git,chameleon-gnupg}: update
Date: Sun, 06 Dec 2026 13:20:18 +0000
Message-ID: <598119.rc4816938118@nixpkgs.nixlore.dev>
In-Reply-To: <598119.patch.ab56815c1cac@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev> <598119.patch.ab56815c1cac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119#discussion_r4816938118
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206132018.Lnkzm3OnBY6cBoF_gJk9u9TzV-ButTr9tNehkstVuic@z>

> diff --git a/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix b/pkgs/by-name/se/sequoia-chameleon-gnupg/package.nix
> @@ -15,30 +16,38 @@
> [...]
>      sqlite
>    ];
>  
> +  # OpenSSL backend for PQC support
> +  buildNoDefaultFeatures = true;
> +  buildFeatures = [
> +    "crypto-openssl"
> +    "dane"

Same here: The `dane` addition should appear in a separate commit. The `openssl` usage should appear in a separate commit and the above comment should be above this list item, not broadly above all of these arguments...
