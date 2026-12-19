From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanata: 1.12.0 -> 1.13.0
Date: Sat, 19 Dec 2026 05:42:06 +0000
Message-ID: <604380.rc4986442286@nixpkgs.nixlore.dev>
In-Reply-To: <604380.patch.da5e36f7d30d@nixpkgs.nixlore.dev>
References: <604380@nixpkgs.nixlore.dev> <604380.patch.da5e36f7d30d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604380#discussion_r4986442286
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219054206.SCfCAE3S85xnQxCBqyPGD8OrWJa6BRxqE-ix641xopE@z>

> diff --git a/pkgs/by-name/ka/kanata/package.nix b/pkgs/by-name/ka/kanata/package.nix
> @@ -16,18 +18,24 @@
> [...]
> +    hash = "sha256-EelkEZvYIWoQLivSsRomWCiWzigsIbjQvyxsfv4/jqA=";
>    };
>  
> -  cargoHash = "sha256-4UBN4I35ZPPPL68LxxPna9Fs9sATCiwoTbWgHYwqOjs=";
> +  cargoHash = "sha256-lQEOCTg4vJULNAUEB+Ab/ghtoAEAaxZtKXRNlcjzlL8=";
>  
> -  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> +  env.PKG_CONFIG_PATH = "${libudev-zero}/lib/pkgconfig";

This is not needed, at least for `udev`, probably also for `libudev-zero`.  I guess you have to add this because you wrongly put the udev lib into `nativeBuildInputs`.
