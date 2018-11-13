From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libredirect: misc changes
Date: Tue, 13 Nov 2018 21:58:46 +0000
Message-ID: <50302.rc233238108@nixpkgs.nixlore.dev>
In-Reply-To: <50302.rc233077130@nixpkgs.nixlore.dev>
References: <50302@nixpkgs.nixlore.dev> <50302.rc233077130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50302#discussion_r233238108
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/libredirect/default.nix b/pkgs/build-support/libredirect/default.nix
> @@ -8,30 +8,42 @@ stdenv.mkDerivation {
> [...]
> +
> +  outputs = ["out" "hook"];
>  
>    buildPhase = ''
> -    $CC -Wall -std=c99 -O3 -shared libredirect.c \
> -      -o "libredirect$shlibext" -fPIC -ldl
> +    $CC -Wall -std=c99 -O3 -fPIC -ldl -shared \
> +      ${lib.optionalString stdenv.isDarwin "-Wl,-install_name $out/lib/$libName"} \

thanks
