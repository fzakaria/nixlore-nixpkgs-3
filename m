From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] mold: 3.0.0 -> 3.1.0, add Darwin support
Date: Sat, 02 Jan 2027 10:31:01 +0000
Message-ID: <609808.rc5121939499@nixpkgs.nixlore.dev>
In-Reply-To: <609808.patch.0dcb03308c2a@nixpkgs.nixlore.dev>
References: <609808@nixpkgs.nixlore.dev> <609808.patch.0dcb03308c2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609808#discussion_r5121939499
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mold-unwrapped/package.nix b/pkgs/by-name/mo/mold-unwrapped/package.nix
> @@ -132,7 +132,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>        designed to speed up builds.
>      '';
>      homepage = "https://github.com/rui314/mold";
> -    changelog = "https://github.com/rui314/mold/releases/tag/v${finalAttrs.version}";
> +    changelog = "https://github.com/rui314/mold/releases/tag/${finalAttrs.src.tag}";

Don't do this.
https://github.com/NixOS/nixpkgs/issues/367739
