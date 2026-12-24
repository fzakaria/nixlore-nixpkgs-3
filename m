From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: reserve space for Swift install names on Darwin
Date: Thu, 24 Dec 2026 19:19:38 +0000
Message-ID: <606039.rc5049520889@nixpkgs.nixlore.dev>
In-Reply-To: <606039.patch.ea8270d88685@nixpkgs.nixlore.dev>
References: <606039@nixpkgs.nixlore.dev> <606039.patch.ea8270d88685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606039#discussion_r5049520889
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
> @@ -71,6 +72,12 @@ stdenv.mkDerivation (finalAttrs: {
>      })
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    # Reserve space for install_name_tool when linking Swift binaries.

Wonder if we should apply it unconditionally.
