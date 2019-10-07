From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: adds better CMake support
Date: Mon, 07 Oct 2019 17:22:25 +0000
Message-ID: <70606.rc332140265@nixpkgs.nixlore.dev>
In-Reply-To: <70606.patch.bae34d8c663e@nixpkgs.nixlore.dev>
References: <70606@nixpkgs.nixlore.dev> <70606.patch.bae34d8c663e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70606#discussion_r332140265
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/default.nix b/pkgs/development/libraries/tbb/default.nix
> @@ -25,6 +25,10 @@ with stdenv.lib; stdenv.mkDerivation rec {
>      rm $out/include/index.html
>    '';
>  
> +  postFixup = ''
> +    substituteAll ${./FindTBB.cmake} $out/FindTBB.cmake
> +  '';
> +

How is this supposed to work? If my memory serves correctly, our CMake setup hooks do not search `$out` but actually search some path like `$out/share/cmake` for all `buildInputs` in order to find `.cmake` files. You'd have to have some other workaround for this anyway, wouldn't you?
