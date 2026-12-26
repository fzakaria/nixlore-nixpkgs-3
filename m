From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-sq: disable tests (always fail on rust-1.100)
Date: Sat, 26 Dec 2026 02:44:30 +0000
Message-ID: <606973.rc5058440052@nixpkgs.nixlore.dev>
In-Reply-To: <606973.rc5048487668@nixpkgs.nixlore.dev>
References: <606973@nixpkgs.nixlore.dev> <606973.rc5048487668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606973#discussion_r5058440052
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
> @@ -55,9 +55,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    # key store daemon binds a loopback socket
>    __darwinAllowLocalNetworking = true;
>  
> -  doCheck = true;
> +  # Had to disable checks and installchecks on rust 1.100 untils fixed upstream:
> +  #   https://gitlab.com/sequoia-pgp/sequoia-sq/-/work_items/677

> Maybe we can try https://gitlab.com/sequoia-pgp/sequoia-sq/-/merge_requests/750/diffs instead?

Doesn't look like they're related
