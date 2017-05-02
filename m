From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] kubernetes: 1.5.6 -> 1.7.1
Date: Tue, 02 May 2017 09:34:07 +0000
Message-ID: <25426.rc114280981@nixpkgs.nixlore.dev>
In-Reply-To: <25426.patch.a5e6eee74438@nixpkgs.nixlore.dev>
References: <25426@nixpkgs.nixlore.dev> <25426.patch.a5e6eee74438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25426#discussion_r114280981
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes.nix b/nixos/modules/services/cluster/kubernetes.nix
> @@ -56,6 +53,35 @@ let
> [...]
> +      value = mkOption {
> +        description = "Value of taint.";
> +        type = types.str;
> +      };
> +      effect = mkOption {
> +        description = "Effect of taint.";
> +        example = "NoSchedule";
> +        type = types.str;

Can we make this option an enum?
