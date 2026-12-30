From: "rachyandco" <rachyandco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nym-vpnd, nym-vpnc, nym-vpn-app: init at 2026.18.1; nixos/nym-vpn: init module
Date: Wed, 30 Dec 2026 23:50:53 +0000
Message-ID: <520938.rc5104303169@nixpkgs.nixlore.dev>
In-Reply-To: <520938.rc3634016191@nixpkgs.nixlore.dev>
References: <520938@nixpkgs.nixlore.dev> <520938.rc3634016191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520938#discussion_r5104303169
X-GitHub-Login: rachyandco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

 All three packages now use cargoHash, and the vendored Cargo.lock is deleted.
