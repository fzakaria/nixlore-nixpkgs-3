From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: networking.services: Add vpnc module
Date: Mon, 20 Jan 2020 21:35:39 +0000
Message-ID: <77892.rc368733170@nixpkgs.nixlore.dev>
In-Reply-To: <77892.rc368078771@nixpkgs.nixlore.dev>
References: <77892@nixpkgs.nixlore.dev> <77892.rc368078771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77892#discussion_r368733170
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpnc.nix b/nixos/modules/services/networking/vpnc.nix
> @@ -0,0 +1,97 @@
> [...]
> +        Xauth username ${value.username}
> +        Password helper ${pkgs.systemd}/bin/systemd-ask-password
> +        Script ${pkgs.vpnc}/etc/vpnc/vpnc-script
> +        '';
> +    };
> +  };
> +  up = pkgs.writeScript "up" ''
> +    #!${pkgs.bash}/bin/bash

Even better is `pkgs.runtimeShell`. `stdenv.shell` is not correct when cross-compiling
