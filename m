From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oracle-instantclient: fixes dylib rpath on macos
Date: Sat, 18 Aug 2018 09:12:19 +0000
Message-ID: <45157.rc211069800@nixpkgs.nixlore.dev>
In-Reply-To: <45157.patch.0aa26ae76671@nixpkgs.nixlore.dev>
References: <45157@nixpkgs.nixlore.dev> <45157.patch.0aa26ae76671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45157#discussion_r211069800
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/oracle-instantclient/default.nix b/pkgs/development/libraries/oracle-instantclient/default.nix
> @@ -61,9 +63,7 @@ in stdenv.mkDerivation rec {
>      install -Dm644 sdk/demo/* $out/share/${name}/demo
>  
>      # PECL::oci8 will not build without this
> -    if [ \! -e "$out/lib/libclntsh${extLib}" ]; then
> -      ln -s $out/lib/libclntsh${extLib}.12.1 $out/lib/libclntsh${extLib}
> -    fi

Uff, the symlink already seems to exist in the darwin zipfile, but not in the linux one, so the build on darwin would now fail.
We indeed need to check for existence, sorry for the confusion. Could you add these back in, plus a comment above that this symlink only exists in zipfiles for some platforms?
