From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-sq: disable tests (always fail on rust-1.100)
Date: Sat, 26 Dec 2026 17:52:46 +0000
Message-ID: <606973.rc5062001502@nixpkgs.nixlore.dev>
In-Reply-To: <606973.rc5061719570@nixpkgs.nixlore.dev>
References: <606973@nixpkgs.nixlore.dev> <606973.rc5061719570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606973#discussion_r5062001502
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
> @@ -55,9 +55,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
> -  doCheck = true;
> +  # Had to disable checks and installchecks on rust 1.100 untils fixed upstream:
> +  #   https://gitlab.com/sequoia-pgp/sequoia-sq/-/work_items/677
> +  doCheck = false;
>    nativeInstallCheckInputs = [ versionCheckHook ];
> -  doInstallCheck = true;
> +  doInstallCheck = false;

Oh, good point! Flipped back to `doInstallCheck = true;`.
