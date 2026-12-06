From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] sequoia-*: use OpenSSL backend for PQC support; sequoia-{wot,git,chameleon-gnupg}: update
Date: Sun, 06 Dec 2026 13:17:02 +0000
Message-ID: <598119.rc4816926334@nixpkgs.nixlore.dev>
In-Reply-To: <598119.patch.c181b588dbd8@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev> <598119.patch.c181b588dbd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119#discussion_r4816926334
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206131702.bIYG6SHHIXJGBlvp7mbxct-UsotGLGlw7XJudJmjPlU@z>

> diff --git a/pkgs/by-name/se/sequoia-wot/package.nix b/pkgs/by-name/se/sequoia-wot/package.nix
> @@ -12,16 +13,19 @@
> [...]
> +    hash = "sha256-14OcJHxpNDhd4EPYL2vLShc7FDNTQAihH4VCNP5z32g=";
>    };
>  
> -  cargoHash = "sha256-ykQbFoMH9+HILSlqhPuuW0xaNnUpXiSbhzQfNo66IKc=";
> +  cargoHash = "sha256-zdDsl78uxhD3J+xaWTKEEeLduE02elywWJFPYWweVw0=";
> +
> +  # upstream has no crypto-openssl feature
> +  cargoPatches = [ ./openssl-backend.patch ];

Again, comment is relevant only to the patch, please split the lines. Next, did you try to send this patch upstream? Upstream is usually very kind and replies fast. I am totally :-1: on maintaining our patch just for the age of PQC :).
