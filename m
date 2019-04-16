From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/light: add control options
Date: Tue, 16 Apr 2019 20:06:56 +0000
Message-ID: <59742.rc275970361@nixpkgs.nixlore.dev>
In-Reply-To: <59742.rc275967595@nixpkgs.nixlore.dev>
References: <59742@nixpkgs.nixlore.dev> <59742.rc275967595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59742#discussion_r275970361
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/light.nix b/nixos/modules/programs/light.nix
> @@ -17,11 +18,82 @@ in
> [...]
> +    };
> +
> +    system.activationScripts.setup-light = ''
> +      ${light} -N ${toString cfg.minimumBrightness}
> +      ${light} -O
> +    '';
> +
> +    systemd.services.light = {

https://www.freedesktop.org/software/systemd/man/systemd-backlight@.service.html
