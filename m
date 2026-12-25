From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: reserve space for Swift install names on Darwin
Date: Fri, 25 Dec 2026 18:30:23 +0000
Message-ID: <606039.rc5056536981@nixpkgs.nixlore.dev>
In-Reply-To: <606039.rc5049520889@nixpkgs.nixlore.dev>
References: <606039@nixpkgs.nixlore.dev> <606039.rc5049520889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606039#discussion_r5056536981
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
> @@ -71,6 +72,12 @@ stdenv.mkDerivation (finalAttrs: {
>      })
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +    # Reserve space for install_name_tool when linking Swift binaries.

Nominally we support cross to Darwin, right? So maybe we do want it unconditional? (Or should it be `stdenv.targetPlatform.isDarwin`? I get confused).

That said, this is only until the next CMake release, so I'm not incredibly concerned about it
