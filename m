From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] sequoia-*: use OpenSSL backend for PQC support; sequoia-{wot,git}: update
Date: Wed, 30 Dec 2026 07:18:21 +0000
Message-ID: <598119.rc5095367572@nixpkgs.nixlore.dev>
In-Reply-To: <598119.rc4816938118@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev> <598119.rc4816938118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119#discussion_r5095367572
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230071821.ahnWbdrX-nDrgkv_OcGRFMoHnUZb0vkgIWdFSYZFUo4@z>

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

This one actually already had `dane` enabled by default, I'm listing it manually now because of `buildNoDefaultFeatures`. I can't remember, but I think I originally wanted to turn it on for the others so that they'd match chameleon.

Updated the OpenSSL comment to the same one as sq
