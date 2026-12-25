From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vellum: 1.0.0 -> 2.0.1, nixos/vellum: add graphics driver selection
Date: Fri, 25 Dec 2026 11:50:29 +0000
Message-ID: <597599.rc5054751178@nixpkgs.nixlore.dev>
In-Reply-To: <597599.patch.4923c28c246c@nixpkgs.nixlore.dev>
References: <597599@nixpkgs.nixlore.dev> <597599.patch.4923c28c246c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597599#discussion_r5054751178
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225115029.5qLWf1qacsfd6tgct8gLqj1vD7Jo68Jvdu06YiTsxN4@z>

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

I'm not sure if this is the best way to check if we're on nvidia?
