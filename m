From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nghttp2: 1.19.0 -> 1.20.0
Date: Thu, 16 Mar 2017 06:38:42 +0000
Message-ID: <23944.rc106347539@nixpkgs.nixlore.dev>
In-Reply-To: <23944.rc106312842@nixpkgs.nixlore.dev>
References: <23944@nixpkgs.nixlore.dev> <23944.rc106312842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23944#discussion_r106347539
X-GitHub-Login: kirelagin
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

The difference is that the latter won’t work on non-nixos, right? I thought, we were not doing this kind of things.
