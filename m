From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: md5 -> sha256
Date: Wed, 21 Sep 2016 08:16:22 +0000
Message-ID: <18802.rc79780652@nixpkgs.nixlore.dev>
In-Reply-To: <18802.patch.356bae0aa9c8@nixpkgs.nixlore.dev>
References: <18802@nixpkgs.nixlore.dev> <18802.patch.356bae0aa9c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18802#discussion_r79780652
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -28,25 +28,17 @@ let
> [...]
>    fetchSrc = {name, sha256}: fetchurl {
>      url = "http://download.documentfoundation.org/libreoffice/src/${subdir}/libreoffice-${name}-${version}.tar.xz";
>      inherit sha256;
>    };
>  
>    srcs = {
> -    third_party = [ (fetchurl rec {
> +    third_party = [ (let md5 = "185d60944ea767075d27247c3162b3bc"; in fetchurl rec {

Why is this md5 still needed?
