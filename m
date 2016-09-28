From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: kubernetes update package and module
Date: Wed, 28 Sep 2016 14:34:14 +0000
Message-ID: <19023.rc80931126@nixpkgs.nixlore.dev>
In-Reply-To: <19023.rc80897352@nixpkgs.nixlore.dev>
References: <19023@nixpkgs.nixlore.dev> <19023.rc80897352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19023#discussion_r80931126
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/kubernetes.nix b/nixos/modules/services/cluster/kubernetes.nix
> @@ -527,109 +640,678 @@ in {
> [...]
> -          rm ${cfg.dataDir}/.dockercfg || true
> -          ln -fs ${pkgs.writeText "kubernetes-dockercfg" cfg.dockerCfg} ${cfg.dataDir}/.dockercfg
> -        '';
> -      };
> -
> -      services.kubernetes.package = mkDefault pkgs.kubernetes;
> +      systemd.tmpfiles.rules = [
> +        "d /run/kubernetes 0755 root root -"

They point to same location(symlink) on nixos, but will change as it is inconsistent.
