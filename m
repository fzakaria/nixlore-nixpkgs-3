From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-cache: init at 0.3.4
Date: Fri, 21 Feb 2020 14:15:17 +0000
Message-ID: <77310.rc382602843@nixpkgs.nixlore.dev>
In-Reply-To: <77310.patch.afdb826d000e@nixpkgs.nixlore.dev>
References: <77310@nixpkgs.nixlore.dev> <77310.patch.afdb826d000e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77310#discussion_r382602843
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-cache/default.nix b/pkgs/development/tools/rust/cargo-cache/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  buildInputs = lib.optional stdenv.isDarwin libiconv;
> +
> +  checkPhase = ''
> +    cargo test -- \
> +      --skip CargoCachePaths \
> +      --skip alternative_registry_works \
> +      --skip cargo_new_and_run_local

After cursory look at these tests, my impression is that `alternative_registry_works` requires internet access, and the other two could probably be made to work by setting `HOME = "."`?
