From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/virtualisation.podman: Init module
Date: Mon, 20 Apr 2020 22:39:39 +0000
Message-ID: <85604.rc411739058@nixpkgs.nixlore.dev>
In-Reply-To: <85604.rc411691942@nixpkgs.nixlore.dev>
References: <85604@nixpkgs.nixlore.dev> <85604.rc411691942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85604#discussion_r411739058
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman.nix b/nixos/modules/virtualisation/podman.nix
> @@ -0,0 +1,186 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +
> +    environment.systemPackages = [
> +      pkgs.podman # Docker compat
> +      pkgs.runc # Default container runtime
> +      pkgs.crun # Default container runtime (cgroups v2)
> +      pkgs.conmon # Container runtime monitor
> +      pkgs.skopeo # Interact with container registry

You can still call `podman build` without explicitly adding `buildah`. My feeling is that it doesn't really belong in this module but I could easily be convinced otherwise.
