From: "jbboehr" <jbboehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockroachdb: create service
Date: Fri, 30 Nov 2018 22:01:11 +0000
Message-ID: <38665.rc238015960@nixpkgs.nixlore.dev>
In-Reply-To: <38665.rc237955255@nixpkgs.nixlore.dev>
References: <38665@nixpkgs.nixlore.dev> <38665.rc237955255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38665#discussion_r238015960
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
> @@ -0,0 +1,170 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +        description = "
> +          Whether to enable the CockroachDB server.
> +        ";
> +      };
> +
> +      package = mkOption {

It seems pretty standard to include this option. I think it's useful enough to be able to override the package with a user-supplied package (maybe you need 2.1 plus commit `xyz`). Yes, you could also override the service with a user-supplied service. I can't say whether or not it's worth the extra option, but the harm in having it seems minimal since it doesn't have any significant code to go with it.
