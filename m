From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Thu, 03 Oct 2019 17:35:39 +0000
Message-ID: <66978.rc331163441@nixpkgs.nixlore.dev>
In-Reply-To: <66978.rc325401257@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev> <66978.rc325401257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#discussion_r331163441
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-config.nix b/nixos/modules/virtualisation/digital-ocean-config.nix
> @@ -0,0 +1,206 @@
> [...]
> +        description = "Run the kernel RNG entropy seeding script from the Digital Ocean vendor data";
> +        wantedBy = [ "network.target" ];
> +        path = [ pkgs.curl pkgs.mpack ];
> +        script = ''
> +          set -eo pipefail
> +          TEMPDIR=$(mktemp -d)
> +          curl -fsSL http://169.254.169.254/metadata/v1/vendor-data | munpack -tC $TEMPDIR
> +          ENTROPY_SEED=$(grep -rl "DigitalOcean Entropy Seed script" $TEMPDIR)

> I'd be interested to see an example of all these downloaded files to see what they look like and what other info they contain.

[Example here](https://gist.github.com/arcnmx/d324d8f2cad362c89a2c28f20a785e71).
