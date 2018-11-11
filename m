From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libredirect: Add support for Darwin
Date: Sun, 11 Nov 2018 23:27:21 +0000
Message-ID: <50246.rc232510064@nixpkgs.nixlore.dev>
In-Reply-To: <50246.rc232503390@nixpkgs.nixlore.dev>
References: <50246@nixpkgs.nixlore.dev> <50246.rc232503390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50246#discussion_r232510064
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/libredirect/default.nix b/pkgs/build-support/libredirect/default.nix
> @@ -5,15 +5,14 @@ stdenv.mkDerivation {
> [...]
>    unpackPhase = "cp ${./libredirect.c} libredirect.c";
>  
> -  buildPhase =
> -    ''
> -      gcc -Wall -std=c99 -O3 -shared libredirect.c -o libredirect.so -fPIC -ldl
> -    '';
> +  buildPhase = ''
> +    cc -Wall -std=c99 -O3 -shared libredirect.c -o libredirect.so -fPIC -ldl

fixed in d76ec52
