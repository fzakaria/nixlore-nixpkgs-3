From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Generalize notion of arch-dependent modules
Date: Wed, 31 May 2017 21:25:32 +0000
Message-ID: <26287.rc119477903@nixpkgs.nixlore.dev>
In-Reply-To: <26287.patch.6360b80e0979@nixpkgs.nixlore.dev>
References: <26287@nixpkgs.nixlore.dev> <26287.patch.6360b80e0979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26287#discussion_r119477903
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-libs.nix b/nixos/modules/config/system-libs.nix
> @@ -0,0 +1,114 @@
> [...]
> +	  <note><para>Packages placed here are stripped of files in
> +          <filename>/lib</filename> to avoid library path contamination.</para></note>
> +        '';
> +      };
> +
> +      unsafePackages = mkOption {
> +        type = types.function types.attrs (types.listOf types.package);
> +        default = pkgs: [];

`pkgs` is provided as argument of the module, why do you need a function here?
