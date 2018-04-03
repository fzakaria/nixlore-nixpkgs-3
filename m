From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initial NixOS module for LIRC
Date: Tue, 03 Apr 2018 08:09:06 +0000
Message-ID: <32045.rc178743162@nixpkgs.nixlore.dev>
In-Reply-To: <32045.patch.533efd0cfd4a@nixpkgs.nixlore.dev>
References: <32045@nixpkgs.nixlore.dev> <32045.patch.533efd0cfd4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32045#discussion_r178743162
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/lirc.nix b/nixos/modules/services/hardware/lirc.nix
> @@ -0,0 +1,86 @@
> [...]
> +    in {
> +      description = "LIRC daemon service";
> +      after = [ "network.target" ];
> +
> +      unitConfig.Documentation = [ "man:lircd(8)" ];
> +
> +      serviceConfig = {
> +        ExecStartPre = "${pkgs.coreutils}/bin/install -o lirc -g lirc -m 750 -d /run/lirc";

This should be ```RuntimeDirectory = "lirc";``` instead
