From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.idea-community: add darwin support
Date: Mon, 23 Sep 2019 08:58:51 +0000
Message-ID: <64467.rc327008697@nixpkgs.nixlore.dev>
In-Reply-To: <64467.patch.01f0c10ba229@nixpkgs.nixlore.dev>
References: <64467@nixpkgs.nixlore.dev> <64467.patch.01f0c10ba229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64467#discussion_r327008697
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
> @@ -29,20 +34,20 @@ let drv = stdenv.mkDerivation rec {
> [...]
>      find $out -type f -perm -0100 \
>          -exec patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
>          --set-rpath "$rpath" {} \;
>      find $out -name "*.so" -exec patchelf --set-rpath "$rpath" {} \;
>    '';
>  
> -  rpath = lib.makeLibraryPath ([
> +  rpath = if stdenv.hostPlatform.system == "x86_64-darwin" then "" else (lib.makeLibraryPath ([

see optionalString
