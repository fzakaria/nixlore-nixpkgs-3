From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Icecream support
Date: Sun, 05 Apr 2020 14:04:12 +0000
Message-ID: <84324.rc403706412@nixpkgs.nixlore.dev>
In-Reply-To: <84324.rc403672298@nixpkgs.nixlore.dev>
References: <84324@nixpkgs.nixlore.dev> <84324.rc403672298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84324#discussion_r403706412
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/icecream/daemon.nix b/nixos/modules/services/networking/icecream/daemon.nix
> @@ -0,0 +1,165 @@
> [...]
> +        '';
> +      };
> +
> +      baseDir = mkOption {
> +        type = types.path;
> +        default = "/var/tmp/icecc-daemon";
> +        description = ''
> +          Maximum size in Megabytes of cache used to store compile environments of compile clients.

There is no automatic escaping, as escaping rules are not the same for all software.

> Reasoning behind this was to give the user the ability to put this on a different partition

On NixOS it is not much harder to define a bind mount of the partition you want to use on `/var/run/icecc-daemon`.

Anyway, you know the software better than me, so up to you.
