From: "mat8913" <mat8913@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/upower: Allow customization of UPower.conf
Date: Tue, 03 Dec 2019 02:59:24 +0000
Message-ID: <73968.rc352964541@nixpkgs.nixlore.dev>
In-Reply-To: <73968.rc352761018@nixpkgs.nixlore.dev>
References: <73968@nixpkgs.nixlore.dev> <73968.rc352761018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73968#discussion_r352964541
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/upower.nix b/nixos/modules/services/hardware/upower.nix
> @@ -54,6 +220,24 @@ in
>  
>      systemd.packages = [ cfg.package ];
>  
> +    systemd.services.upower.environment.UPOWER_CONF_FILE_NAME = pkgs.writeTextFile {

On NixOS, UPower loads its config from its store path by default. (`/nix/store/wr1699ff89pp60fcfbv42ixw8ci8h9m9-upower-0.99.11/etc/UPower/UPower.conf` on my computer). That's why I needed to set `UPOWER_CONF_FILE_NAME`.
