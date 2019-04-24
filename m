From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/packagekit: make it not error out + test
Date: Wed, 24 Apr 2019 09:18:57 +0000
Message-ID: <60146.rc278030878@nixpkgs.nixlore.dev>
In-Reply-To: <60146.patch.1bc408ec3af8@nixpkgs.nixlore.dev>
References: <60146@nixpkgs.nixlore.dev> <60146.patch.1bc408ec3af8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60146#discussion_r278030878
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/packagekit.nix b/nixos/modules/services/misc/packagekit.nix
> @@ -33,26 +34,32 @@ in
> [...]
> +        default = "test_nop";
> +        description = ''
> +          PackageKit supports multiple different backends and `auto` which
> +          should do the right thing.
> +          </para>
> +          <para>
> +          On NixOS however, we do not have a backend compatible with nix 2.0
> +          (refer to https://github.com/NixOS/nix/issues/233) so we have to force

Probably should use a link like `<link xlink:href="https://theissue">Some words</link>`
