From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs service: add support for TLS communication
Date: Sat, 22 Jul 2017 18:01:35 +0000
Message-ID: <27340.rc128901832@nixpkgs.nixlore.dev>
In-Reply-To: <27340.rc128896646@nixpkgs.nixlore.dev>
References: <27340@nixpkgs.nixlore.dev> <27340.rc128896646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27340#discussion_r128901832
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/glusterfs.nix b/nixos/modules/services/network-filesystems/glusterfs.nix
> @@ -5,6 +5,22 @@ with lib;
> [...]
> +  else
> +  ''
> +    rm -f /var/lib/glusterd/secure-access
> +  '';
> +
> +  restartTriggers = [
> +    config.environment.etc."ssl/glusterfs.pem".source
> +    config.environment.etc."ssl/glusterfs.key".source

> What is a better approach?

Giving it a path (that's not in the nix store).

For example, `nixops` has a `keys` functionality that places secret keys into a special directory that doesn't survive reboots.
