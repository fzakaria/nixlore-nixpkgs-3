From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.at-spi2-core: Set environment variable `NO_AT_BRIDGE=1` if disabled
Date: Tue, 12 Dec 2017 19:16:51 +0000
Message-ID: <32592.rc156467397@nixpkgs.nixlore.dev>
In-Reply-To: <32592.patch.a42e9c3aa0c3@nixpkgs.nixlore.dev>
References: <32592@nixpkgs.nixlore.dev> <32592.patch.a42e9c3aa0c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32592#discussion_r156467397
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome3/at-spi2-core.nix b/nixos/modules/services/desktops/gnome3/at-spi2-core.nix
> @@ -28,14 +28,15 @@ with lib;
> [...]
> -
> -  };
> +  config = mkMerge [
> +    mkIf config.services.gnome3.at-spi2-core.enable {
> +      environment.systemPackages = [ pkgs.at_spi2_core ];
> +      services.dbus.packages = [ pkgs.at_spi2_core ];
> +      systemd.packages = [ pkgs.at_spi2_core ];
> +    };

Only after the `config` attribute, lists items are not supposed to end with semicolons.
