From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Adding the sed replacement sd, written in rust
Date: Tue, 16 Apr 2019 16:17:42 +0000
Message-ID: <54761.rc275881853@nixpkgs.nixlore.dev>
In-Reply-To: <54761.patch.9eebb7cc20bd@nixpkgs.nixlore.dev>
References: <54761@nixpkgs.nixlore.dev> <54761.patch.9eebb7cc20bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54761#discussion_r275881853
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/default.nix b/pkgs/tools/misc/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +with rustPlatform;
> +
> +buildRustPackage rec {
> +  name = "sd-${version}";
> +  version = "0.4.3";
> +
> +  cargoSha256 = "08zzn3a32xfjkmpawcjppn1mr26ws3iv40cckiz8ldz4qc8y9gdh";

This hash is from the `exa` package. Should be changed to the correct value that you can get from a failed build, like [described in the manual](https://nixos.org/nixpkgs/manual/#compiling-rust-applications-with-cargo).
