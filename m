From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdedup: fix broken build
Date: Sat, 14 Mar 2020 21:51:25 +0000
Message-ID: <82616.rc392622175@nixpkgs.nixlore.dev>
In-Reply-To: <82616.patch.99ba54742b7c@nixpkgs.nixlore.dev>
References: <82616@nixpkgs.nixlore.dev> <82616.patch.99ba54742b7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82616#discussion_r392622175
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/rdedup/default.nix b/pkgs/tools/backup/rdedup/default.nix
> @@ -13,9 +13,9 @@ rustPlatform.buildRustPackage rec {
>      sha256 = "0y34a3mpghdmcb2rx4z62q0s351bfmy1287d75mm07ryfgglgsd7";
>    };
>  
> -  cargoSha256 = "1zvg68ilgpnd95b36jvna9h1jr5d72x1a0g6flw2x6sd0msc0mdw";
> +  cargoSha256 = "0akwb7ak4h1i1zk4wcn27zyqjz6mrchs47014xbzw22rj8h8dx92";

Note that the `cargoDeps` changes its hash, because now we're applying the patch to the `Cargo.lock` inside.
