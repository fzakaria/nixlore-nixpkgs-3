From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: reserve space for Swift install names on Darwin
Date: Fri, 25 Dec 2026 21:02:11 +0000
Message-ID: <606039.rc5057122388@nixpkgs.nixlore.dev>
In-Reply-To: <606039.rc5049520889@nixpkgs.nixlore.dev>
References: <606039@nixpkgs.nixlore.dev> <606039.rc5049520889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606039#discussion_r5057122388
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
> @@ -71,6 +72,12 @@ stdenv.mkDerivation (finalAttrs: {
>      })
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    # Reserve space for install_name_tool when linking Swift binaries.

We usually want to apply patches unconditionally just because it increases the chance of finding patch failures.

e.g., if the patch fails to apply with the next version of CMake, it would prevent CMake from building until the patch is dropped. Otherwise, there’s a chance Darwin could end up broken because Linux would still build.
