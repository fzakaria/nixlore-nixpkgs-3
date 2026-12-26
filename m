From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-sq: disable tests (always fail on rust-1.100)
Date: Sat, 26 Dec 2026 16:53:41 +0000
Message-ID: <606973.rc5061719570@nixpkgs.nixlore.dev>
In-Reply-To: <606973.patch.37876ef7438c@nixpkgs.nixlore.dev>
References: <606973@nixpkgs.nixlore.dev> <606973.patch.37876ef7438c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606973#discussion_r5061719570
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226165341.dpEbyohIFtCqyA8YjJeE6y1eXSE2aWt0l8_iRFYwSPA@z>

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

This still works.
