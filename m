From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-fuzz: init at 0.5.3
Date: Tue, 08 May 2018 06:32:17 +0000
Message-ID: <40159.rc186628292@nixpkgs.nixlore.dev>
In-Reply-To: <40159.patch.376c55fcea12@nixpkgs.nixlore.dev>
References: <40159@nixpkgs.nixlore.dev> <40159.patch.376c55fcea12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40159#discussion_r186628292
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-fuzz/default.nix b/pkgs/development/tools/rust/cargo-fuzz/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    let
> +      source = fetchFromGitHub {
> +        owner = "rust-fuzz";
> +        repo = "cargo-fuzz";
> +        rev = version;
> +        sha256 = "1l452fnjw7i10nrd4y4rssi5d457vgjp6rhdr9cnq32bjhdkprrs";
> +      };
> +      cargo-lock = fetchurl {

You could add a simple comment like: Run `cargo build` in the project source to generate a new `Cargo.lock` file
