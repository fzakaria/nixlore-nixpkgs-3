From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pd plugins
Date: Fri, 08 Dec 2017 22:32:16 +0000
Message-ID: <32465.rc155891236@nixpkgs.nixlore.dev>
In-Reply-To: <32465.patch.c6fd8415a63e@nixpkgs.nixlore.dev>
References: <32465@nixpkgs.nixlore.dev> <32465.patch.c6fd8415a63e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32465#discussion_r155891236
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pd-plugins/timbreid/default.nix b/pkgs/applications/audio/pd-plugins/timbreid/default.nix
> @@ -1,30 +1,45 @@
> [...]
> -    mv timbreID-0.6.0-src/tID/* .
> -    rm -rf timbreID-0.6.0-src/tID/
> -    rm -rf timbreID-0.6.0-src/INSTALL.txt
>    '';
>  
> +  buildPhase = ''
> +    make tIDLib.o all
> + '';

Are those arguments needed? `tIDLib.o` looks useless. Specify needed arguments in `makeFlags`. By replacing the `buildPhase` you effectively ignore the value of `makeFlags`.
