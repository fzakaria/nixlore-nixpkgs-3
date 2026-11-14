From: "abus-sh" <abus-sh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cogfly: add darwin build
Date: Sat, 14 Nov 2026 00:12:47 +0000
Message-ID: <586565.rc4570120347@nixpkgs.nixlore.dev>
In-Reply-To: <586565.patch.225ed82bf4eb@nixpkgs.nixlore.dev>
References: <586565@nixpkgs.nixlore.dev> <586565.patch.225ed82bf4eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586565#discussion_r4570120347
X-GitHub-Login: abus-sh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114001247.kVNPFN8ZAIOz8hlV2J9PmY14SYMBUKdsZhu_dk2UrUU@z>

> diff --git a/pkgs/by-name/co/cogfly/package.nix b/pkgs/by-name/co/cogfly/package.nix
> @@ -23,13 +23,15 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-noOe0Jyb53swzloY7e1TWI6oYzOpQclrTU38/R5mvXk=";
>    };
>  
> +  patches = [ ./fix-macos-open-saves.patch ];

This patch does open the parent directory of the save directory, rather than the save directory. I think it's worth a conversation upstream to either get this patch merged or figure out what a macOS fix looks like. Regardless, I think this is a reasonable patch until something is introduced upstream.
