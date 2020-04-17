From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/k3s: add initial k3s service
Date: Fri, 17 Apr 2020 07:46:20 +0000
Message-ID: <84783.rc410049965@nixpkgs.nixlore.dev>
In-Reply-To: <84783.rc410030975@nixpkgs.nixlore.dev>
References: <84783@nixpkgs.nixlore.dev> <84783.rc410030975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84783#discussion_r410049965
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +      }
> +    ];
> +
> +    virtualisation.docker = mkIf cfg.docker {
> +      enable = mkDefault true;
> +    };
> +
> +    services.k3s = mkIf (cfg.role == "server") {

No, that's fine with an assertion.
