From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heatseeker: fix finding stty
Date: Tue, 07 Apr 2020 21:12:33 +0000
Message-ID: <84662.rc405116200@nixpkgs.nixlore.dev>
In-Reply-To: <84662.patch.4df94369519a@nixpkgs.nixlore.dev>
References: <84662@nixpkgs.nixlore.dev> <84662.patch.4df94369519a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84662#discussion_r405116200
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/heatseeker/default.nix b/pkgs/tools/misc/heatseeker/default.nix
> @@ -13,6 +13,13 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoSha256 = "0jnlcm7v29m4nc318qgf7r7jvs80s7n04fw83imm506vwr9rxbx9";
>  
> +  # https://github.com/rschmitt/heatseeker/issues/42
> +  # I've suggested using `/usr/bin/env stty`, but doing that isn't quite as simple
> +  # as a substitution, and this works since we have the path to coreutils stty.
> +  patchPhase = ''
> +    substituteInPlace src/screen/unix.rs --replace "/bin/stty" "${coreutils}/bin/stty"

You need to add `coreutils` as an argument (on the first line) to make `ofborg` happy again.
