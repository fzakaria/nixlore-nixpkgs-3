From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/k3s: add initial k3s service
Date: Thu, 16 Apr 2020 07:33:08 +0000
Message-ID: <84783.rc409341566@nixpkgs.nixlore.dev>
In-Reply-To: <84783.patch.47c75b6e326b@nixpkgs.nixlore.dev>
References: <84783@nixpkgs.nixlore.dev> <84783.patch.47c75b6e326b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84783#discussion_r409341566
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +      default = "";
> +      example = "--no-deploy traefik --cluster-cidr 10.24.0.0/16";
> +    };
> +
> +    disableAgent = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = "Only run the server. This option only makes sense for a server.";

Ideally, you could add a `assert` in the config to check this.
