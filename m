From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.28 -> 6.0.6
Date: Wed, 08 May 2019 14:03:15 +0000
Message-ID: <60943.rc282081021@nixpkgs.nixlore.dev>
In-Reply-To: <60943.patch.5bec9dc65b46@nixpkgs.nixlore.dev>
References: <60943@nixpkgs.nixlore.dev> <60943.patch.5bec9dc65b46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60943#discussion_r282081021
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/virtualbox.nix b/nixos/tests/virtualbox.nix
> @@ -29,6 +45,10 @@ let
>        "${pkgs.dbus.daemon}/bin/dbus-daemon" --fork \
>          --config-file="${pkgs.dbus.daemon}/share/dbus-1/system.conf"
>  
> +      # Some programs (e.g. VBoxService, systemd-detect-virt) load libdbus
> +      # using dlopen(), make sure that works.
> +      export LD_LIBRARY_PATH=${pkgs.dbus.lib}/lib

I think this needs to be debugged further, whether it's broken on NixOS too (and whether we need to add dbus to rpath)
