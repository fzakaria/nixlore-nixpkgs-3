From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/virtualisation.podman: Init module
Date: Tue, 21 Apr 2020 06:46:00 +0000
Message-ID: <85604.rc411914550@nixpkgs.nixlore.dev>
In-Reply-To: <85604.patch.43f383c46472@nixpkgs.nixlore.dev>
References: <85604@nixpkgs.nixlore.dev> <85604.patch.43f383c46472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85604#discussion_r411914550
X-GitHub-Login: saschagrunert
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

What is the reason we ship skopeo with podman?
