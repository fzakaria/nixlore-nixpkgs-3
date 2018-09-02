From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Sun, 02 Sep 2018 19:47:06 +0000
Message-ID: <45670.rc214551067@nixpkgs.nixlore.dev>
In-Reply-To: <45670.patch.e2380e79e191@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev> <45670.patch.e2380e79e191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#discussion_r214551067
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes/scheduler.nix b/nixos/modules/services/cluster/kubernetes/scheduler.nix
> @@ -0,0 +1,92 @@
> [...]
> +    extraOpts = mkOption {
> +      description = "Kubernetes scheduler extra command line options.";
> +      default = "";
> +      type = str;
> +    };
> +
> +    featureGates = mkOption {
> +      description = "List set of feature gates";

Another "list set" -- I guess this was already around before your changes
