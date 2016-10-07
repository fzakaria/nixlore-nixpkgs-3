From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esqueleto: fix compilation with ghc-8.0.1
Date: Fri, 07 Oct 2016 15:18:40 +0000
Message-ID: <19331.rc82410326@nixpkgs.nixlore.dev>
In-Reply-To: <19331.patch.c171c407860f@nixpkgs.nixlore.dev>
References: <19331@nixpkgs.nixlore.dev> <19331.patch.c171c407860f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19331#discussion_r82410326
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -766,6 +766,16 @@ self: super: {
>      '';
>    });
>  
> +  # use master with patch that has build fixes
> +  esqueleto = appendPatch (overrideCabal super.esqueleto (drv: {
> +    src = pkgs.fetchFromGitHub {

This patch pins our version of `esqueleto` unconditionally to an more or less arbitrary git commit plus patches that upstream has not approved in any way. This kind of override is a maintenance nightmare because it will silently break updates in the main `hackage-packages.nix` file.
