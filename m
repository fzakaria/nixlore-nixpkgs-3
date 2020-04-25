From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: 1.0.20200401 -> 1.0.20200413
Date: Sat, 25 Apr 2020 18:22:54 +0000
Message-ID: <85984.rc415115936@nixpkgs.nixlore.dev>
In-Reply-To: <85984.rc415058103@nixpkgs.nixlore.dev>
References: <85984@nixpkgs.nixlore.dev> <85984.rc415058103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85984#discussion_r415115936
X-GitHub-Login: Ma27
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

Fixed this.
