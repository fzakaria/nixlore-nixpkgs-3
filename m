From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Mon, 22 Jul 2019 16:27:37 +0000
Message-ID: <58464.rc305915700@nixpkgs.nixlore.dev>
In-Reply-To: <58464.rc276236232@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev> <58464.rc276236232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#discussion_r305915700
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-config.nix b/nixos/modules/virtualisation/digital-ocean-config.nix
> @@ -0,0 +1,153 @@
> [...]
> +        description = "Run the kernel RNG entropy seeding script from the Digital Ocean vendor data";
> +        wantedBy = [ "multi-user.target" ];
> +        path = [ pkgs.curl pkgs.mpack ];
> +        script = ''
> +          set -e
> +          TEMPDIR=$(mktemp -d)
> +          curl --retry-connrefused http://169.254.169.254/metadata/v1/vendor-data | munpack -C $TEMPDIR
> +          $TEMPDIR/entropy-seed

For what it's worth, I'm using the following variant:

```bash
curl http://169.254.169.254/metadata/v1/vendor-data | munpack -tC $TEMPDIR
ENTROPY_SEED=$(grep -rl "DigitalOcean Entropy Seed script" $TEMPDIR)
${pkgs.runtimeShell} $ENTROPY_SEED
```
