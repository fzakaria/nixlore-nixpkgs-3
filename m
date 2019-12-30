From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden_rs: 1.9.1 -> 1.13.0
Date: Mon, 30 Dec 2019 15:57:44 +0000
Message-ID: <74927.rc362023746@nixpkgs.nixlore.dev>
In-Reply-To: <74927.patch.a14051d08c66@nixpkgs.nixlore.dev>
References: <74927@nixpkgs.nixlore.dev> <74927.patch.a14051d08c66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74927#discussion_r362023746
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden_rs/default.nix b/pkgs/tools/security/bitwarden_rs/default.nix
> @@ -2,30 +2,29 @@
> [...]
>    nativeBuildInputs = [ pkgconfig ];
>    buildInputs = [ openssl ] ++ stdenv.lib.optionals stdenv.isDarwin [ Security CoreServices ];
> 
>    RUSTC_BOOTSTRAP = 1;
> 
> -  cargoSha256 = "0p39gqrqdmgqhngp1qyh6jl0sp0ifj5n3bxfqafjbspb4zph3ls4";
> +  cargoSha256 = "03szl83r9mjn08mqkwah8fmzpszci8ay7ki69yx1rgv3zx7npnxk";
> +  cargoBuildFlags = [ "--features sqlite" ];

I'd keep the `dbBackend` flag (as mentioned above, this currently breaks eval as well) and validate the option's value using `types.enum` (this means that you can see all supported backends when looking e.g. at `configuration.nix(5)`) **and** in the package (to ensure that people get an evaluation error for invalid backends during eval when using e.g. `bitwarden_rs` from Nix on a non-NixOS system).

Also I'm wondering if it makes sense to provide e.g. a `bitwarden_rs-full`/`bitwarden_rs-minimal`, but I haven't checked the final closure sizes, so I'm not sure how many variants we actually want to add.
