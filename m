From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Replace netcat-openbsd with libressl
Date: Sat, 28 Apr 2018 17:59:51 +0000
Message-ID: <39634.rc184861116@nixpkgs.nixlore.dev>
In-Reply-To: <39634.rc184845641@nixpkgs.nixlore.dev>
References: <39634@nixpkgs.nixlore.dev> <39634.rc184845641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39634#discussion_r184861116
X-GitHub-Login: matthewbauer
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

The problem with somethig like this is that it’s not obvious what is in the netcat output. For instance should nc.1 go in man or netcat?
