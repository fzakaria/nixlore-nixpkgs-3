From: "greyxp1" <greyxp1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vellum: 1.0.0 -> 2.0.1, nixos/vellum: add graphics driver selection
Date: Fri, 25 Dec 2026 18:43:06 +0000
Message-ID: <597599.rc5056587153@nixpkgs.nixlore.dev>
In-Reply-To: <597599.rc5054751178@nixpkgs.nixlore.dev>
References: <597599@nixpkgs.nixlore.dev> <597599.rc5054751178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597599#discussion_r5056587153
X-GitHub-Login: greyxp1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/wayland/vellum.nix b/nixos/modules/services/wayland/vellum.nix
> @@ -48,9 +52,30 @@ in
> [...]
> +    };
>    };
>  
>    config = mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion =
> +          cfg.graphicsDriver != "nvidia" || lib.elem "nvidia" config.services.xserver.videoDrivers;

Switched it to `hardware.nvidia.enabled`
