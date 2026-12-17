From: "paumr" <paumr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update hans to version 2.0.0 and harden the module
Date: Thu, 17 Dec 2026 16:38:12 +0000
Message-ID: <602901.rc4965534432@nixpkgs.nixlore.dev>
In-Reply-To: <602901.patch.235a1b42ceec@nixpkgs.nixlore.dev>
References: <602901@nixpkgs.nixlore.dev> <602901.patch.235a1b42ceec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901#discussion_r4965534432
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217163812.bD8mqkTSFXxsMEHL0mMCDkgRb6tIqc38pGoGmcJziqk@z>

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

is there a platform you are not supporting? if not, you can use:
``` nix
platforms = lib.platforms.all;
```
