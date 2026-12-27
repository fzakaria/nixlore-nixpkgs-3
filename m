From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add PKCS#11 support for LUKS unlocking
Date: Sun, 27 Dec 2026 14:13:54 +0000
Message-ID: <607101.rc5066704681@nixpkgs.nixlore.dev>
In-Reply-To: <607101.patch.b24704394769@nixpkgs.nixlore.dev>
References: <607101@nixpkgs.nixlore.dev> <607101.patch.b24704394769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607101#discussion_r5066704681
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227141354.XeMNrH03EI9MGr7fNWYuRlcxCPYApSux2D0f27kFEsQ@z>

> diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
> @@ -6,15 +6,69 @@
> [...]
> +      pluginEnv = pkgs.buildEnv {
> +        name = "${prefix}pcscd-plugins";
> +        paths = map (p: "${p}/pcsc/drivers") plugins;
> +      };
> +
> +      # Always pass a reader configuration file, even if empty. Otherwise
> +      # pcscd tries to parse every file in /etc as reader configuration.
> +      # https://github.com/NixOS/nixpkgs/issues/121088

This should become unnecessary once https://github.com/NixOS/nixpkgs/pull/608014 landed.
