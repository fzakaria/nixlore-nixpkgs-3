From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-bindgen-cli: init at 0.2.51
Date: Fri, 30 Aug 2019 08:32:13 +0000
Message-ID: <67722.rc319410543@nixpkgs.nixlore.dev>
In-Reply-To: <67722.patch.9bffa5a6a53b@nixpkgs.nixlore.dev>
References: <67722@nixpkgs.nixlore.dev> <67722.patch.9bffa5a6a53b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67722#discussion_r319410543
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wasm-bindgen-cli/default.nix b/pkgs/development/tools/wasm-bindgen-cli/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  buildInputs = [ openssl ];
> +  nativeBuildInputs = [ pkgconfig ];
> +
> +  cargoSha256 = "0a7w99az4yqlzi6nh0hyrpalvps6nzc5cbzgrimf1vg7kh16plxr";
> +  cargoPatches = [ ./0001-Add-cargo.lock-for-rustPlatform.buildRustPackage-in-.patch ];
> +  cargoBuildFlags = [ "-p" pname ];
> +
> +  meta = with lib; {

Please add platforms.
