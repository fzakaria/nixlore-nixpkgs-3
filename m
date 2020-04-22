From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onedrive: init
Date: Wed, 22 Apr 2020 23:10:46 +0000
Message-ID: <77734.rc413393844@nixpkgs.nixlore.dev>
In-Reply-To: <77734.patch.8132886abdde@nixpkgs.nixlore.dev>
References: <77734@nixpkgs.nixlore.dev> <77734.patch.8132886abdde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77734#discussion_r413393844
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/onedrive.nix b/nixos/modules/services/networking/onedrive.nix
> @@ -0,0 +1,88 @@
> [...]
> +  options.services.onedrive = {
> +    enable = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = "Enable OneDrive service";
> +    };
> +
> +     package = lib.mkOption {

Do we have multiple onedrive packages to choose from or does the single package have a lot of compile time flags that people would want to set? If not, get rid of this.
