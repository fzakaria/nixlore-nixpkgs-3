From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotty: wrap to prevent installing all the files in profile
Date: Sun, 07 Jan 2018 00:11:38 +0000
Message-ID: <33330.rc160037833@nixpkgs.nixlore.dev>
In-Reply-To: <33330.patch.6c6f620e5908@nixpkgs.nixlore.dev>
References: <33330@nixpkgs.nixlore.dev> <33330.patch.6c6f620e5908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33330#discussion_r160037833
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scala/dotty.nix b/pkgs/development/compilers/scala/dotty.nix
> @@ -1,46 +1,28 @@
> [...]
> -  version = "0.4.0-RC1";
> -  name = "dotty-${version}";
> -
> -  src = fetchurl {
> -    url = "https://github.com/lampepfl/dotty/releases/download/${version}/${name}.tar.gz";
> -    sha256 = "1d1ab08b85bd6898ce6273fa50818de0d314fc6e5377fb6ee05494827043321b";
> +let
> +  self = {

This `self` only has one attribute and thus could be omitted:

```
let
    dotty-bare = callPackage ./dotty-bare.nix {
      inherit stdenv fetchurl makeWrapper jre;
    };
in
```
