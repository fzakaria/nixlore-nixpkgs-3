From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: Remove pkg/obj directory from the build outputs.
Date: Tue, 25 Sep 2018 02:55:30 +0000
Message-ID: <47260.rc220046079@nixpkgs.nixlore.dev>
In-Reply-To: <47260.rc219789923@nixpkgs.nixlore.dev>
References: <47260@nixpkgs.nixlore.dev> <47260.rc219789923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47260#discussion_r220046079
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.11.nix b/pkgs/development/compilers/go/1.11.nix
> @@ -178,6 +178,7 @@ stdenv.mkDerivation rec {
>  
>    preFixup = ''
>      rm -r $out/share/go/pkg/bootstrap
> +    rm -r $out/share/go/pkg/obj

Nevermind - I was confused. The obj folder is correctly deleted and running go install with the modified package doesn't appear to cause any standard library recompilation.
