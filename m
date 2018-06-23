From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Even more android fixes
Date: Sat, 23 Jun 2018 17:51:18 +0000
Message-ID: <42412.rc197618664@nixpkgs.nixlore.dev>
In-Reply-To: <42412.rc197616929@nixpkgs.nixlore.dev>
References: <42412@nixpkgs.nixlore.dev> <42412.rc197616929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42412#discussion_r197618664
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/libiconv/default.nix b/pkgs/os-specific/darwin/apple-source-releases/libiconv/default.nix
> @@ -1,15 +1,18 @@
> [...]
>  
> -  preConfigure = stdenv.lib.optionalString stdenv.hostPlatform.isiOS ''
> +  preConfigure = lib.optionalString stdenv.hostPlatform.isiOS ''
>      sed -i 's/darwin\*/ios\*/g' configure libcharset/configure
>    '';
>  
> -  configureFlags = stdenv.lib.optionals enableStatic [ "--enable-static" "--disable-shared" ];
> +  configureFlags = lib.optional enableStatic "--enable-static"

(And same for normal `libiconv`)
