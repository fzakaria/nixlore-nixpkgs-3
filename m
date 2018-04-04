From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Monthly update for Gambit and Gerbil
Date: Wed, 04 Apr 2018 01:23:25 +0000
Message-ID: <38365.rc179005335@nixpkgs.nixlore.dev>
In-Reply-To: <38365.patch.a48bfdc26079@nixpkgs.nixlore.dev>
References: <38365@nixpkgs.nixlore.dev> <38365.patch.a48bfdc26079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38365#discussion_r179005335
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/build.nix b/pkgs/development/compilers/gerbil/build.nix
> @@ -0,0 +1,86 @@
> [...]
> +
> +  dontStrip = true;
> +
> +  meta = {
> +    description = "Gerbil Scheme";
> +    homepage    = "https://github.com/vyzo/gerbil";
> +    license     = stdenv.lib.licenses.lgpl2;
> +    platforms   = stdenv.lib.platforms.linux;

please use `stdenv.lib.platforms.unix` to also consider darwin
