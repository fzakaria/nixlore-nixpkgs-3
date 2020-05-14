From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tarpaulin: init at 0.12.4
Date: Thu, 14 May 2020 05:26:59 +0000
Message-ID: <87571.rc424878381@nixpkgs.nixlore.dev>
In-Reply-To: <87571.patch.81b7c9368c23@nixpkgs.nixlore.dev>
References: <87571@nixpkgs.nixlore.dev> <87571.patch.81b7c9368c23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87571#discussion_r424878381
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/cargo-tarpaulin/default.nix b/pkgs/development/tools/analysis/cargo-tarpaulin/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  nativeBuildInputs = [
> +    pkgconfig
> +  ];
> +  buildInputs = [ openssl ];
> +
> +  cargoSha256 = "12hkzq2xn4g5k94kjirjnnz4dddqg7akxnp3qyfkz092vvp25k9z";
> +  # Could not get all tests to pass
> +  checkPhase = null;

Please try with `checkFlags = [ "--test-threads" "1" ];` - those are the flags used in upstream CI. :)
