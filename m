From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Replace netcat-openbsd with libressl
Date: Sat, 28 Apr 2018 08:36:05 +0000
Message-ID: <39634.rc184845641@nixpkgs.nixlore.dev>
In-Reply-To: <39634.patch.c2148482c2b4@nixpkgs.nixlore.dev>
References: <39634@nixpkgs.nixlore.dev> <39634.patch.c2148482c2b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39634#discussion_r184845641
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libressl/default.nix b/pkgs/development/libraries/libressl/default.nix
> @@ -11,6 +11,8 @@ let
>        inherit sha256;
>      };
>  
> +    configureFlags = [ "--enable-nc" ];
> +
>      enableParallelBuilding = true;
>  
>      outputs = [ "bin" "dev" "out" "man" ];

Maybe a separate output for netcat? It feels weird to me that if I install netcat I also get a ssl library.
