From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/k3s: add initial k3s service
Date: Fri, 10 Apr 2020 06:47:40 +0000
Message-ID: <84783.rc406627265@nixpkgs.nixlore.dev>
In-Reply-To: <84783.rc406276957@nixpkgs.nixlore.dev>
References: <84783@nixpkgs.nixlore.dev> <84783.rc406276957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84783#discussion_r406627265
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +              TasksMax = "infinity";
> +              Restart = "always";
> +              RestartSec = "5s";
> +              ExecStart = "${pkgs.k3s}/bin/k3s ${cfg.role} ${flags}";
> +            };
> +          };
> +
> +        environment.systemPackages = [ pkgs.k3s ] ++ (if cfg.docker then [ pkgs.docker ] else []);

Ah, yup, makes sense
