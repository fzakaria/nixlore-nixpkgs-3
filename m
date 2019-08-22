From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] oracle-instantclient: 12.2.0.1.0 -> 19.3.0.0.0
Date: Thu, 22 Aug 2019 11:20:30 +0000
Message-ID: <67206.rc316624808@nixpkgs.nixlore.dev>
In-Reply-To: <67206.rc316459421@nixpkgs.nixlore.dev>
References: <67206@nixpkgs.nixlore.dev> <67206.rc316459421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67206#discussion_r316624808
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/oracle-instantclient/default.nix b/pkgs/development/libraries/oracle-instantclient/default.nix
> @@ -1,71 +1,123 @@
> [...]
> +  '';
>  
> -    # PECL::oci8 will not build without this
> -    # this symlink only exists in dist zipfiles for some platforms
> -    ln -sfn $out/lib/libclntsh${extLib}.12.1 $out/lib/libclntsh${extLib}
> +  postFixup = optionalString stdenv.isDarwin ''
> +    for exe in "$out/bin/"* ; do
> +      install_name_tool -add_rpath "$lib/lib" "$exe"

fixed by only running `install_name_tool` on non-symlinks.
