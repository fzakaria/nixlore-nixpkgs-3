From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: 1.0.20200401 -> 1.0.20200413
Date: Sat, 25 Apr 2020 12:58:35 +0000
Message-ID: <85984.rc415058103@nixpkgs.nixlore.dev>
In-Reply-To: <85984.patch.a4347f2b9248@nixpkgs.nixlore.dev>
References: <85984@nixpkgs.nixlore.dev> <85984.patch.a4347f2b9248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85984#discussion_r415058103
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireguard-tools/default.nix b/pkgs/tools/networking/wireguard-tools/default.nix
> @@ -47,7 +47,12 @@ stdenv.mkDerivation rec {
>      done
>    '';
>  
> -  passthru.updateScript = ./update.sh;
> +  passthru = {
> +    updateScript = ./update.sh;
> +    tests = {
> +      inherit (nixosTests) wg-quick wireguard-generated wireguard-namespaces;

I think we should also have plain `wireguard` here (the file at `nixos/tests/wireguard/default.nix` is also a test).
