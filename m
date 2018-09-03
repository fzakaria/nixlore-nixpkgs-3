From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage, fetchcargo: optionally use the real config from cargo vendor
Date: Mon, 03 Sep 2018 14:43:24 +0000
Message-ID: <45889.rc214710616@nixpkgs.nixlore.dev>
In-Reply-To: <45889.rc214609644@nixpkgs.nixlore.dev>
References: <45889@nixpkgs.nixlore.dev> <45889.rc214609644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45889#discussion_r214710616
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -61,14 +68,19 @@ in stdenv.mkDerivation (args // {
> [...]
> -      replace-with = 'vendored-sources'
> -
> -      [source.vendored-sources]
> -      directory = '$(pwd)/$cargoDepsCopy'
> -    EOF
> +  '' + (if useRealVendorConfig then ''
> +      sed "s|directory = \".*\"|directory = \"$(pwd)/$cargoDepsCopy\"|g" \
> +        "$(pwd)/$cargoDepsCopy/.cargo/config" > .cargo/config

The fact, that there are so many prior issues and PRs about this is annoying. I really should've done my research, sorry for that.

Also, the fact that the output of cargo-vendor can change really did not come to my mind. As you say it, it is clear to me that my PR wouldn't be the good solution I was hoping for, but more of a hack.

I wonder if it would be better to close this PR and open another one, as your proposal really changes the direction where this is going?
