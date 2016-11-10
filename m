From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 10 Nov 2016 20:56:33 +0000
Message-ID: <16540.rc87483737@nixpkgs.nixlore.dev>
In-Reply-To: <16540.rc87397575@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.rc87397575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r87483737
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/contacts/default.nix b/pkgs/tools/misc/contacts/default.nix
> @@ -9,15 +9,15 @@ stdenv.mkDerivation rec {
> [...]
>  
>    installPhase = ''
>      mkdir -p $out/bin
> -    cp ./build/Deployment/contacts $out/bin
> +    cp ./contacts-*/Build/Products/Default-*/contacts $out/bin
>    '';
>  
> +  NIX_LDFLAGS = " -F${Foundation}/Library/Frameworks/ -F${AddressBook}/Library/Frameworks/";

Sorry, email lost context of thread. I meant that no, Foundation isn't part of stdenv. CoreFoundation is. First of all, very few unix-flavored packages (of the sort we need in the stdenv) use Foundation (more use CoreFoundation, but even that isn't super common), and second of all, it makes the stdenv "unfree" from Hydra's viewpoint, which would be pretty awful 😄
