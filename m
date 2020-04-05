From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Icecream support
Date: Sun, 05 Apr 2020 09:08:47 +0000
Message-ID: <84324.rc403672298@nixpkgs.nixlore.dev>
In-Reply-To: <84324.patch.733181d7664c@nixpkgs.nixlore.dev>
References: <84324@nixpkgs.nixlore.dev> <84324.patch.733181d7664c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84324#discussion_r403672298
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

It does not look like the right description.
Does this path really need to be customizable ? For example I expect the command will break if this contains spaces.
