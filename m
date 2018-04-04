From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Monthly update for Gambit and Gerbil
Date: Wed, 04 Apr 2018 01:22:42 +0000
Message-ID: <38365.rc179005267@nixpkgs.nixlore.dev>
In-Reply-To: <38365.patch.d50469adc7eb@nixpkgs.nixlore.dev>
References: <38365@nixpkgs.nixlore.dev> <38365.patch.d50469adc7eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38365#discussion_r179005267
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/build.nix b/pkgs/development/compilers/gambit/build.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  doCheck = true;
> +
> +  meta = {
> +    description = "Optimizing Scheme to C compiler";
> +    homepage    = "http://gambitscheme.org";
> +    license     = stdenv.lib.licenses.lgpl2;
> +    platforms   = stdenv.lib.platforms.linux;

please use `stdenv.lib.platforms.unix` to also consider darwin
