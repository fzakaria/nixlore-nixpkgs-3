From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Tue, 23 Apr 2019 12:07:17 +0000
Message-ID: <58464.rc277643430@nixpkgs.nixlore.dev>
In-Reply-To: <58464.rc276236232@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev> <58464.rc276236232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#discussion_r277643430
X-GitHub-Login: eamsden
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

Actually this is a known issue with munpack, since 2005 at least! https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=211472

That bug report from 2005 is talking about the same version of munpack packaged by nixpkgs now. I think we need an alternate solution, if we are going to grab the entropy data at all.
