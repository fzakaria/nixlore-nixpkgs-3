From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nym-vpnd, nym-vpnc, nym-vpn-app: init at 2026.18.1; nixos/nym-vpn: init module
Date: Wed, 22 Jul 2026 21:41:31 +0000
Message-ID: <520938.rc3634016191@nixpkgs.nixlore.dev>
In-Reply-To: <520938.patch.e7db09bb19ad@nixpkgs.nixlore.dev>
References: <520938@nixpkgs.nixlore.dev> <520938.patch.e7db09bb19ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520938#discussion_r3634016191
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260722214131.dXSI1cmoQZeJwlYYKdfOTwoSpdsOtEf7-uBdjkkfxBw@z>

> diff --git a/pkgs/by-name/ny/nym-vpn-app/package.nix b/pkgs/by-name/ny/nym-vpn-app/package.nix
> @@ -0,0 +1,152 @@
> [...]
> +    name = "${pname}-${version}-npm-deps";
> +    inherit src;
> +    sourceRoot = "${src.name}/nym-vpn-app";
> +    hash = "sha256-6itLxZprZTL0LyB51CIjOLLRQYKEmjQY1SKxY4Nf/DQ=";
> +  };
> +  npmRoot = "nym-vpn-app";
> +
> +  # Cargo.lock contains two git dependencies that need explicit hashes.

I think the new fetcher can take care of this, did you try with just `cargoHash`?
