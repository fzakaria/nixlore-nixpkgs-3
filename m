From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/k3s: add initial k3s service
Date: Thu, 09 Apr 2020 15:19:20 +0000
Message-ID: <84783.rc406282023@nixpkgs.nixlore.dev>
In-Reply-To: <84783.patch.47c75b6e326b@nixpkgs.nixlore.dev>
References: <84783@nixpkgs.nixlore.dev> <84783.patch.47c75b6e326b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84783#discussion_r406282023
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +          enable = mkDefault true;
> +        };
> +      }
> +    )
> +    (
> +      mkIf cfg.enable {
> +        systemd.services.k3s = let
> +          flags = concatStrings (

Take a look at similar piece in [`docker-container`](https://github.com/NixOS/nixpkgs/blob/47daa683c9f38f9ae84a3d1cd6f50583215ad0c0/nixos/modules/virtualisation/docker-containers.nix#L224) module.
