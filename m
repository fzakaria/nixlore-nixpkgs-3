From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: 12.2.7->13.2.4
Date: Wed, 24 Jul 2019 21:38:40 +0000
Message-ID: <49866.rc307033230@nixpkgs.nixlore.dev>
In-Reply-To: <49866.patch.b26df49660af@nixpkgs.nixlore.dev>
References: <49866@nixpkgs.nixlore.dev> <49866.patch.b26df49660af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49866#discussion_r307033230
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ceph.nix b/nixos/modules/services/network-filesystems/ceph.nix
> @@ -157,6 +163,27 @@ in
>            A comma-separated list of subnets that will be used as cluster networks in the cluster.
>          '';
>        };
> +
> +      rgwMimeTypesFile = mkOption {
> +        type = with types; nullOr path;
> +        default = "${pkgs.mime-types}/etc/mime.types";

This should use defaultText: https://github.com/NixOS/nixpkgs/blob/2e869f71a7aebf0e96114cf7317b73583e893eac/nixos/modules/config/krb5/default.nix#L86-L87
