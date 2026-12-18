From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update hans to version 2.0.0 and harden the module
Date: Fri, 18 Dec 2026 15:11:05 +0000
Message-ID: <602901.rc4979237394@nixpkgs.nixlore.dev>
In-Reply-To: <602901.rc4965534432@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev> <602901.rc4965534432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901#discussion_r4979237394
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

good to know, thx!
