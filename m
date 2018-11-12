From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libredirect: Add support for Darwin
Date: Mon, 12 Nov 2018 08:33:11 +0000
Message-ID: <50246.rc232567705@nixpkgs.nixlore.dev>
In-Reply-To: <50246.patch.34dd1c68f877@nixpkgs.nixlore.dev>
References: <50246@nixpkgs.nixlore.dev> <50246.patch.34dd1c68f877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50246#discussion_r232567705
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
> +    $CC -Wall -std=c99 -O3 -shared libredirect.c -o libredirect.so -fPIC -ldl

technically speaking the file extension should be .dylib on Darwin. I don't know if it's worth changing at this change will force all the users to also add some conditions
