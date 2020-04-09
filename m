From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/k3s: add initial k3s service
Date: Thu, 09 Apr 2020 15:11:56 +0000
Message-ID: <84783.rc406276957@nixpkgs.nixlore.dev>
In-Reply-To: <84783.patch.47c75b6e326b@nixpkgs.nixlore.dev>
References: <84783@nixpkgs.nixlore.dev> <84783.patch.47c75b6e326b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84783#discussion_r406276957
X-GitHub-Login: misuzu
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

`++ (if cfg.docker then [ pkgs.docker ] else [])` part is [redundant](https://github.com/NixOS/nixpkgs/blob/47daa683c9f38f9ae84a3d1cd6f50583215ad0c0/nixos/modules/virtualisation/docker.nix#L152).
