From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-pack: init at 0.8.1
Date: Mon, 08 Apr 2019 18:34:25 +0000
Message-ID: <58644.rc273183639@nixpkgs.nixlore.dev>
In-Reply-To: <58644.patch.419b7c6bbd0a@nixpkgs.nixlore.dev>
References: <58644@nixpkgs.nixlore.dev> <58644.patch.419b7c6bbd0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58644#discussion_r273183639
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wasm-pack/default.nix b/pkgs/development/tools/wasm-pack/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "wasm-pack";
> +    rev = "v${version}";
> +    sha256 = "1z66m16n4r16zqmnv84a5jndr5x6mdqdq4b1wq929sablwqd2rl4";
> +  };
> +
> +  cargoSha256 = "1xdx0gjqd4zyhnp72hz88rdmgry1m7rcw2j73lh67vp08z74y54y";
> +
> +  nativeBuildInputs = [ pkgconfig openssl ];

This probably links against openssl, in which case it should be in `buildInputs`.
