From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: Add support for the REQUIRE_SIGNIN_VIEW option
Date: Fri, 15 Mar 2019 01:33:56 +0000
Message-ID: <57671.rc265824115@nixpkgs.nixlore.dev>
In-Reply-To: <57671.patch.7b90564d2ab2@nixpkgs.nixlore.dev>
References: <57671@nixpkgs.nixlore.dev> <57671.patch.7b90564d2ab2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57671#discussion_r265824115
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -263,6 +264,15 @@ in
>          '';
>        };
>  
> +      requireSigninView = mkOption {
> +        type = types.bool;

For enable options there's `mkEnableOption`. If you want e.g. a custom description you can do `mkEnableOption "REQUIRE_SIGNIN_VIEW for gitea" // { description = "..." }`.
