From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/deepin-menu: init
Date: Sun, 14 Apr 2019 12:21:09 +0000
Message-ID: <59433.rc275154318@nixpkgs.nixlore.dev>
In-Reply-To: <59433.rc275152932@nixpkgs.nixlore.dev>
References: <59433@nixpkgs.nixlore.dev> <59433.rc275152932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59433#discussion_r275154318
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/deepin/deepin-menu.nix b/nixos/modules/services/desktops/deepin/deepin-menu.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +
> +  ###### implementation
> +
> +  config = lib.mkIf config.services.deepin.deepin-menu.enable {
> +
> +    environment.systemPackages = [ pkgs.deepin.deepin-menu ];

I am not sure. `deepin-menu` installs `$out/bin/deepin-menu`, which is used by the dbus service.
