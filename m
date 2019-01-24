From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Added some reasonable defaults to LIRC's module
Date: Thu, 24 Jan 2019 17:14:27 +0000
Message-ID: <53795.rc250699177@nixpkgs.nixlore.dev>
In-Reply-To: <53795.rc247086158@nixpkgs.nixlore.dev>
References: <53795@nixpkgs.nixlore.dev> <53795.rc247086158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53795#discussion_r250699177
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/lirc.nix b/nixos/modules/services/hardware/lirc.nix
> @@ -19,12 +19,29 @@ in {
> [...]
> +          plugindir       = ${pkgs.lirc}/lib/lirc/plugins
> +          permission      = 666
> +          allow-simulate  = No
> +          repeat-max      = 600
> +
> +          [lircmd]
> +          uinput          = False
> +          nodaemon        = False

agreed.
