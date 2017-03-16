From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.19.0 -> 1.20.0
Date: Thu, 16 Mar 2017 12:45:52 +0000
Message-ID: <23944.rc106407412@nixpkgs.nixlore.dev>
In-Reply-To: <23944.rc106312842@nixpkgs.nixlore.dev>
References: <23944@nixpkgs.nixlore.dev> <23944.rc106312842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23944#discussion_r106407412
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nghttp2/default.nix b/pkgs/development/libraries/nghttp2/default.nix
> @@ -17,27 +17,37 @@ with { inherit (stdenv.lib) optional; };
> [...]
>  
>    enableParallelBuilding = true;
>  
> +  configureFlags = [ "--with-spdylay=no" "--disable-examples" "--disable-python-bindings" ]
> +    ++ optional enableAsioLib "--enable-asio-lib --with-boost-libdir=${boost}/lib";
> +
> +  preInstall = ''
> +    substituteInPlace script/fetch-ocsp-response --replace '#!/usr/bin/env' '#!/run/current-system/sw/bin/env'

Yeah, please don't use global paths like that. There are very few guarantees about what will be in `/sw/bin/` anyway, and even NixOS has `/usr/bin/env`. If you must patch it to something else, make it use an explicit full path from `coreutils`.
