From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] openjdk: 12.0.2 -> 13.0.2
Date: Wed, 11 Mar 2020 00:14:13 +0000
Message-ID: <70983.rc390681840@nixpkgs.nixlore.dev>
In-Reply-To: <70983.rc390477355@nixpkgs.nixlore.dev>
References: <70983@nixpkgs.nixlore.dev> <70983.rc390477355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70983#discussion_r390681840
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/default.nix b/pkgs/development/compilers/openjdk/default.nix
> @@ -1,32 +1,32 @@
> [...]
>    update = ".0.2";
> -  build = "ga";
> +  build = "-ga";
>  
>    openjdk = stdenv.mkDerivation rec {
>      pname = "openjdk" + lib.optionalString headless "-headless";
> -    version = "${major}${update}-${build}";
> +    version = "${major}${update}${build}";

I did it this way because when I initially started working on this, the initial release of 13 was "13+33", i.e. there was no "-" character anywhere in the version.
