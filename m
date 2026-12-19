From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata: 1.12.0 -> 1.13.0
Date: Sat, 19 Dec 2026 07:00:11 +0000
Message-ID: <604380.rc4986712072@nixpkgs.nixlore.dev>
In-Reply-To: <604380.rc4986434737@nixpkgs.nixlore.dev>
References: <604380@nixpkgs.nixlore.dev> <604380.rc4986434737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604380#discussion_r4986712072
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kanata/package.nix b/pkgs/by-name/ka/kanata/package.nix
> @@ -16,18 +18,24 @@
> [...]
> +  cargoHash = "sha256-lQEOCTg4vJULNAUEB+Ab/ghtoAEAaxZtKXRNlcjzlL8=";
>  
> -  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> +  env.PKG_CONFIG_PATH = "${libudev-zero}/lib/pkgconfig";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    libudev-zero

Didn't use it becuase I didn't know it existed X) will do.
