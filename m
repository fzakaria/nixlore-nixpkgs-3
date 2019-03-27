From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/colord: don't run as root
Date: Wed, 27 Mar 2019 21:10:59 +0000
Message-ID: <58458.rc269771897@nixpkgs.nixlore.dev>
In-Reply-To: <58458.patch.f22fbe1175bf@nixpkgs.nixlore.dev>
References: <58458@nixpkgs.nixlore.dev> <58458.patch.f22fbe1175bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58458#discussion_r269771897
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/colord.nix b/nixos/modules/services/x11/colord.nix
> @@ -18,22 +18,23 @@ in {
> [...]
> +    environment.systemPackages = [ pkgs.colord ];
> +
>      services.dbus.packages = [ pkgs.colord ];
>  
>      services.udev.packages = [ pkgs.colord ];
>  
> -    environment.systemPackages = [ pkgs.colord ];
> +    systemd.packages = [ pkgs.colord ];

One disadvantage of using this instead of declaring it in NixOS is that you won't be able to customize the service with NixOS anymore. That might be okay for this service, not sure
