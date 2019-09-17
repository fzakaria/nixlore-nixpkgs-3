From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various cross-compilation fixes
Date: Tue, 17 Sep 2019 22:06:42 +0000
Message-ID: <68889.rc325406686@nixpkgs.nixlore.dev>
In-Reply-To: <68889.patch.101947774c8a@nixpkgs.nixlore.dev>
References: <68889@nixpkgs.nixlore.dev> <68889.patch.101947774c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68889#discussion_r325406686
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/udisks/2-default.nix b/pkgs/os-specific/linux/udisks/2-default.nix
> @@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
>    preConfigure = "NOCONFIGURE=1 ./autogen.sh";
>  
>    configureFlags = [
> -    "--enable-gtk-doc"
> +    "--${if stdenv.buildPlatform == stdenv.hostPlatform then "enable" else "disable"}-gtk-doc"

I think ```lib.enableFeature (stdenv.buildPlatform == stdenv.hostPlatform) "gtk-doc"``` would to the same thing?
