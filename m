From: "friedrich" <friedrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update hans to version 2.0.0 and harden the module
Date: Fri, 18 Dec 2026 00:06:54 +0000
Message-ID: <602901.rc4971032649@nixpkgs.nixlore.dev>
In-Reply-To: <602901.rc4965534432@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev> <602901.rc4965534432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901#discussion_r4971032649
X-GitHub-Login: friedrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218000654.gFWma3QW2X7Sm7gedw7Lf6x9-obLW-Dh1iTN1oKeoWs@z>

> diff --git a/pkgs/by-name/ha/hans/package.nix b/pkgs/by-name/ha/hans/package.nix
> @@ -1,44 +1,48 @@
> [...]
>      '';
>      homepage = "https://code.gerade.org/hans/";
> -    license = lib.licenses.gpl3Plus;
> -    platforms = lib.platforms.linux;
> +    changelog = "https://github.com/friedrich/hans/blob/v${finalAttrs.version}/CHANGES";
> +    license = lib.licenses.mit;
> +    platforms =
> +      lib.platforms.linux ++ lib.platforms.darwin ++ lib.platforms.freebsd ++ lib.platforms.openbsd;

Yes, Hans supports only the platforms in the list, as each requires its own TUN device handling.
