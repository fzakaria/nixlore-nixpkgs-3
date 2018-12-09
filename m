From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] giac: 1.4.9 -> 1.5.0
Date: Sun, 09 Dec 2018 19:22:41 +0000
Message-ID: <51786.rc240049476@nixpkgs.nixlore.dev>
In-Reply-To: <51786.patch.2253b3e76053@nixpkgs.nixlore.dev>
References: <51786@nixpkgs.nixlore.dev> <51786.patch.2253b3e76053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51786#discussion_r240049476
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/nauty/default.nix b/pkgs/applications/science/math/nauty/default.nix
> @@ -6,13 +6,20 @@ stdenv.mkDerivation rec {
> [...]
> +  outputs = [ "out" "dev" ];
>    buildInputs = [];
>    installPhase = ''
> -    mkdir -p "$out"/{bin,share/doc/nauty}
> +    mkdir -p "$out"/{bin,share/doc/nauty} "$dev"/{lib,include/nauty}
>  
> -    cp $(find . -type f -perm -111 \! -name '*.*' ) "$out/bin"
> +    cp $(find . -type f -perm -111 \! -name '*.*' \! -name configure) "$out/bin"

Would be better to use `find -exec cp '{}' target \;` instead
