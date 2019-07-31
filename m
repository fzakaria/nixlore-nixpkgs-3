From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Wed, 31 Jul 2019 14:58:05 +0000
Message-ID: <58464.rc309269309@nixpkgs.nixlore.dev>
In-Reply-To: <58464.patch.1b3f6f5facc5@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev> <58464.patch.1b3f6f5facc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#discussion_r309269309
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-config.nix b/nixos/modules/virtualisation/digital-ocean-config.nix
> @@ -0,0 +1,167 @@
> [...]
> +        enable = cfg.seedEntropy;
> +        description = "Run the kernel RNG entropy seeding script from the Digital Ocean vendor data";
> +        wantedBy = [ "multi-user.target" ];
> +        path = [ pkgs.curl pkgs.mpack ];
> +        script = ''
> +          set -e
> +          TEMPDIR=$(mktemp -d)
> +          curl --retry-connrefused http://169.254.169.254/metadata/v1/vendor-data | munpack -C $TEMPDIR

As has been noted, this fails due to issues with munpack being unable to name the files properly; we can avoid this with the `-t` argument and find the file by its header comment:

```suggestion
          curl --retry-connrefused http://169.254.169.254/metadata/v1/vendor-data | munpack -tC $TEMPDIR
          ENTROPY_SEED=$(grep -rl "DigitalOcean Entropy Seed script" $TEMPDIR)
          ${pkgs.runtimeShell} $ENTROPY_SEED
```
(also remove the following line that executes `$TEMPDIR/entropy-seed`)
