From: "RicArch97" <RicArch97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/labwc: add withUWSM setting
Date: Sat, 02 Jan 2027 02:29:32 +0000
Message-ID: <574018.rc5120204981@nixpkgs.nixlore.dev>
In-Reply-To: <574018.rc4271996744@nixpkgs.nixlore.dev>
References: <574018@nixpkgs.nixlore.dev> <574018.rc4271996744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574018#discussion_r5120204981
X-GitHub-Login: RicArch97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/labwc.nix b/nixos/modules/programs/wayland/labwc.nix
> @@ -14,6 +14,17 @@ in
> [...]
>      package = lib.mkPackageOption pkgs "labwc" { };
> +
> +    withUWSM = lib.mkEnableOption null // {
> +      default = false;
> +      example = true;
> +      description = ''
> +        Launch labwc with the UWSM (Universal Wayland Session Manager) session manager.
> +        This has improved systemd support and is recommended for most users.

I vote to keep it off by default. The session name changes from "labwc" to "labwc-uwsm" . If someone has used "labwc" in their config, e.g. `services.displayManager.defaultSession`, that would break. That's probably worth mentioning in this description, and maybe remove "and is recommended for most users". 

When using Home Manager, you don't need really this, it provides `wayland.windowManager.labwc.systemd`  which does most of what UWSM does.
