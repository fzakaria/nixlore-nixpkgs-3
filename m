From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] networkmanager: enrich dispatcher PATH
Date: Mon, 21 May 2018 08:25:28 +0000
Message-ID: <39142.rc189523909@nixpkgs.nixlore.dev>
In-Reply-To: <39142.patch.f0980c40c135@nixpkgs.nixlore.dev>
References: <39142@nixpkgs.nixlore.dev> <39142.patch.f0980c40c135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39142#discussion_r189523909
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -228,16 +228,29 @@ in {
> [...]
> +
> +                  if [ "$2" != "up" ]; then
> +                      logger "exit: event $2 != up"
> +                  fi
> +
> +                  # coreutils and iproute are in PATH too
> +                  logger "Device $DEVICE_IFACE coming up"
> +              '';

The closing `'''` for pkgs.writeText is missing
