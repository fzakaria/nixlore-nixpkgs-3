From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockroachdb: create service
Date: Sat, 01 Dec 2018 17:43:29 +0000
Message-ID: <38665.rc238070957@nixpkgs.nixlore.dev>
In-Reply-To: <38665.rc237955255@nixpkgs.nixlore.dev>
References: <38665@nixpkgs.nixlore.dev> <38665.rc237955255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38665#discussion_r238070957
X-GitHub-Login: thoughtpolice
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

On second thought, Cockroach has one important distinction that separates it from the other stuff: it has the fully FOSS version and the "Cockroach Community License" (CCL) version with Enterprise features. It's reasonable to assume someone might want, and build, an enterprise copy for themselves. (Whether or not they'd use this module to configure it is a different matter, though).
