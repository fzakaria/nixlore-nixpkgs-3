From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-container: Use new configuration & state directories
Date: Wed, 09 Sep 2020 17:37:52 +0000
Message-ID: <87268.rc485799819@nixpkgs.nixlore.dev>
In-Reply-To: <87268.patch.dc26602aedb9@nixpkgs.nixlore.dev>
References: <87268@nixpkgs.nixlore.dev> <87268.patch.dc26602aedb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87268#discussion_r485799819
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/nixos-container/default.nix b/pkgs/tools/virtualization/nixos-container/default.nix
> @@ -1,4 +1,10 @@
> -{ substituteAll, perlPackages, shadow, utillinux }:
> +{ substituteAll
> +, perlPackages
> +, shadow
> +, utillinux
> +, configurationDirectory ? "/etc/containers"
> +, stateDirectory ? "/var/lib/containers"

I think that we should use the "new" default here, i.e. `/var/lib/nixos-containers` (and `/etc/nixos-containers`).
