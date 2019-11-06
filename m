From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lorri: init at version unstable-2019-10-30
Date: Wed, 06 Nov 2019 19:53:24 +0000
Message-ID: <72889.rc343296336@nixpkgs.nixlore.dev>
In-Reply-To: <72889.rc343071779@nixpkgs.nixlore.dev>
References: <72889@nixpkgs.nixlore.dev> <72889.rc343071779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72889#discussion_r343296336
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/lorri.nix b/nixos/modules/services/development/lorri.nix
> @@ -0,0 +1,57 @@
> [...]
> +      };
> +    };
> +
> +    systemd.user.services.lorri = {
> +      description = "Lorri Daemon";
> +      requires = [ "${socketUnit}.socket" ];
> +      after = [ "${socketUnit}.socket" ];
> +      path = with pkgs; [ nix gnutar gzip ];

Instead of `nix`, I'd use `config.nix.package` to be in par with the version of `nix-daemon` running on the system.
