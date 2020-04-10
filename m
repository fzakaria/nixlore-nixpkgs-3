From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/k3s: add initial k3s service
Date: Fri, 10 Apr 2020 06:48:23 +0000
Message-ID: <84783.rc406627483@nixpkgs.nixlore.dev>
In-Reply-To: <84783.rc406222308@nixpkgs.nixlore.dev>
References: <84783@nixpkgs.nixlore.dev> <84783.rc406222308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84783#discussion_r406627483
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +              Delegate = "yes";
> +              LimitNOFILE = "infinity";
> +              LimitNPROC = "infinity";
> +              LimitCORE = "infinity";
> +              TasksMax = "infinity";
> +              Restart = "always";
> +              RestartSec = "5s";
> +              ExecStart = "${pkgs.k3s}/bin/k3s ${cfg.role} ${flags}";

I think I plumbed it through correctly, thanks for the suggestion
