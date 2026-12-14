From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmrs-gui: init at 2.3.0
Date: Mon, 14 Dec 2026 03:17:46 +0000
Message-ID: <601343.rc4907957957@nixpkgs.nixlore.dev>
In-Reply-To: <601343.patch.1cc85d52cbe4@nixpkgs.nixlore.dev>
References: <601343@nixpkgs.nixlore.dev> <601343.patch.1cc85d52cbe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601343#discussion_r4907957957
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214031746.D80FoST2cNe-1RNbdZ7a1xJkXTueaOOsJ7apAVdYCDM@z>

> diff --git a/pkgs/by-name/nm/nmrs-gui/package.nix b/pkgs/by-name/nm/nmrs-gui/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-8zk6Okdhj5q5B6OB7Q1qH835f/BVsJCuIOz8Rx59nh8=";
> +  };
> +
> +  cargoHash = "sha256-8YdnwWUWxKY8rT3Pje12AsXjDGKSPNTYTKbZPjMugLw=";
> +
> +  postPatch = ''
> +    rm rust-toolchain.toml

Why are you removing this? Does it conflict with the buildRustPackage settings? (Rust is not really my thing)
