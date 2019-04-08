From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] actkbd module: introduce services.actkbd.brightnessControl option
Date: Mon, 08 Apr 2019 19:41:51 +0000
Message-ID: <58609.rc273207787@nixpkgs.nixlore.dev>
In-Reply-To: <58609.patch.f9f4f8a94fe9@nixpkgs.nixlore.dev>
References: <58609@nixpkgs.nixlore.dev> <58609.patch.f9f4f8a94fe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58609#discussion_r273207787
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/actkbd.nix b/nixos/modules/services/hardware/actkbd.nix
> @@ -95,6 +111,51 @@ in
> [...]
> +      };
> +
> +      brightnessControl = {
> +        enable = mkEnableOption ''
> +          Whether to enable display brightness control via sysfs facility.
> +          Step percentage is adjusted in accordance with hardware maximum
> +          brightness value.
> +        '';

`mkEnableOption` already uses `description = "Whether to enable ${name}.";` (see https://github.com/NixOS/nixpkgs/blob/60e8fcf0e56ce881294b06bd1f40069016308162/lib/options.nix).
