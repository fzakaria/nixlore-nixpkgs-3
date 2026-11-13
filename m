From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: bake T3 Connect public identifiers into the web client
Date: Fri, 13 Nov 2026 17:29:15 +0000
Message-ID: <555921.rc4566523814@nixpkgs.nixlore.dev>
In-Reply-To: <555921.rc4566319467@nixpkgs.nixlore.dev>
References: <555921@nixpkgs.nixlore.dev> <555921.rc4566319467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555921#discussion_r4566523814
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113172915.Lszogv-z8uDVxyPuP9AC8R1ebXhyJkpG_brIKBdU8uM@z>

> diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
> @@ -176,7 +181,13 @@ stdenv.mkDerivation (
> [...]
> -        --inherit-argv0
> +        --inherit-argv0 \
> +        ${lib.optionalString stdenv.hostPlatform.isLinux ''--prefix PATH : "${
> +          lib.makeBinPath [
> +            desktop-file-utils
> +            xdg-utils
> +          ]
> +        }"''}

Addressed in https://github.com/NixOS/nixpkgs/pull/555921/commits/02484c880931419da1c7d8e9aa908db7c32d77ff
