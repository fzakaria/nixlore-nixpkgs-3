From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add option to grant additional capabilities to containers
Date: Thu, 22 Sep 2016 04:58:04 +0000
Message-ID: <18823.rc79976132@nixpkgs.nixlore.dev>
In-Reply-To: <18823.rc79932761@nixpkgs.nixlore.dev>
References: <18823@nixpkgs.nixlore.dev> <18823.rc79932761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18823#discussion_r79976132
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
> @@ -367,6 +370,16 @@ in
> [...]
>  
> +            additionalCapabilities = mkOption {
> +              type = types.listOf types.str;
> +              default = [];
> +              example = [ "CAP_NET_ADMIN" "CAP_MKNOD" ];
> +              description = ''
> +                Grant additional capabilities to the container.  See the
> +                capabilities(7) man page for a list of capabilities.

Updated.
