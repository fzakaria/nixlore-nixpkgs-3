From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.secretspec: init at 0.22.0
Date: Fri, 25 Dec 2026 20:09:09 +0000
Message-ID: <601349.rc5056918380@nixpkgs.nixlore.dev>
In-Reply-To: <601349.patch.d6b1eb098bf2@nixpkgs.nixlore.dev>
References: <601349@nixpkgs.nixlore.dev> <601349.patch.d6b1eb098bf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601349#discussion_r5056918380
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225200909.A0F6GL17vqtx9Sg1qJ_Zr9mpslJqkk-ztbL3k1Iyx9s@z>

> diff --git a/pkgs/development/python-modules/secretspec/default.nix b/pkgs/development/python-modules/secretspec/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +      ;
> +    hash = "sha256-4i5JNtH/jpWtzfhp0+TkZCBkPbfLtTjmGG1mzJdy8zo=";
> +  };
> +
> +  nativeBuildInputs = [
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.maturinBuildHook
> +    rustPlatform.bindgenHook

is this needed? The only `clang-sys` user in `Cargo.lock` is `ext-php-rs-bindgen`, via the PHP SDK, which isn't a dependency of the Python crate
