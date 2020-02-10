From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libarchive: link to zstd (split zstd output)
Date: Mon, 10 Feb 2020 18:56:38 +0000
Message-ID: <78910.rc377252948@nixpkgs.nixlore.dev>
In-Reply-To: <78910.patch.fe9a655054c9@nixpkgs.nixlore.dev>
References: <78910@nixpkgs.nixlore.dev> <78910.patch.fe9a655054c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78910#discussion_r377252948
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
> @@ -49,12 +49,14 @@ stdenv.mkDerivation rec {
> [...]
>  
>      substituteInPlace ../programs/zstdless \
> -      --replace "zstdcat" "$out/bin/zstdcat"
> +      --replace "zstdcat" "$bin/bin/zstdcat"
>    '';
>  
> +  outputs = [ "bin" "lib" "dev" "man" "out" ];
> +

This makes `.out` completely empty.  I believe in this case we still just omit `"lib"` so that libraries remain in the main output ([some docs](https://nixos.org/nixpkgs/manual/#sec-multiple-outputs-) but not saying explicitly).
