From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/virtualisation.podman: Init module
Date: Tue, 21 Apr 2020 08:48:16 +0000
Message-ID: <85604.rc411996112@nixpkgs.nixlore.dev>
In-Reply-To: <85604.rc411914550@nixpkgs.nixlore.dev>
References: <85604@nixpkgs.nixlore.dev> <85604.rc411914550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85604#discussion_r411996112
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman.nix b/nixos/modules/virtualisation/podman.nix
> @@ -0,0 +1,194 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +
> +    environment.systemPackages = [
> +      pkgs.podman # Docker compat
> +      pkgs.runc # Default container runtime
> +      pkgs.crun # Default container runtime (cgroups v2)
> +      pkgs.conmon # Container runtime monitor
> +      pkgs.skopeo # Interact with container registry

I think it's just a remnant from my personal module. We can remove Skopeo as podman also knows how to interact with registries.
