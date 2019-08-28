From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] magnetico: init package and service
Date: Wed, 28 Aug 2019 12:20:30 +0000
Message-ID: <64738.rc318547619@nixpkgs.nixlore.dev>
In-Reply-To: <64738.rc318517899@nixpkgs.nixlore.dev>
References: <64738@nixpkgs.nixlore.dev> <64738.rc318517899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64738#discussion_r318547619
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/magnetico.nix b/nixos/modules/services/torrent/magnetico.nix
> @@ -0,0 +1,214 @@
> [...]
> +        ExecStart = "${pkgs.magnetico}/bin/magneticod ${crawlerArgs}";
> +      };
> +    };
> +
> +    systemd.services.magneticow = {
> +      description = "Magnetico web interface";
> +      wantedBy = [ "multi-user.target" ];
> +      after    = [ "network.target" "magneticod.service"];

Done
