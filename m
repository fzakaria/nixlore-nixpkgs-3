From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbolt: 0.9.2 -> 0.9.3
Date: Fri, 29 Jun 2018 02:47:05 +0000
Message-ID: <42743.rc199040437@nixpkgs.nixlore.dev>
In-Reply-To: <42743.patch.228031b8553d@nixpkgs.nixlore.dev>
References: <42743@nixpkgs.nixlore.dev> <42743.patch.228031b8553d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42743#discussion_r199040437
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/thunderbolt/default.nix b/pkgs/os-specific/linux/thunderbolt/default.nix
> @@ -23,11 +24,13 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> -  cmakeFlags = [
> -    "-DCMAKE_BUILD_TYPE='Release'"
> -    "-DUDEV_BIN_DIR=$out/bin"
> -    "-DUDEV_RULES_DIR=$out/udev"
> -  ];
> +  # These can't go in the normal nix cmakeFlags because $out needs to be

See also https://github.com/NixOS/nixpkgs/pull/37693
