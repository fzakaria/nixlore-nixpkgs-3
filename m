From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abduco: 0.6 -> 2018-05-16
Date: Tue, 01 Jan 2019 16:55:00 +0000
Message-ID: <53147.rc244642541@nixpkgs.nixlore.dev>
In-Reply-To: <53147.rc244642321@nixpkgs.nixlore.dev>
References: <53147@nixpkgs.nixlore.dev> <53147.rc244642321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53147#discussion_r244642541
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/abduco/default.nix b/pkgs/tools/misc/abduco/default.nix
> @@ -1,29 +1,31 @@
> [...]
> -        sha256 = "1x1m58ckwsprljgmdy93mvgjyg9x3cqrzdf3mysp0mx97zhhj2f9";
> -    };
> +  CFLAGS = stdenv.lib.optionalString stdenv.isDarwin "-D_DARWIN_C_SOURCE";
>  
> -    configFile = optionalString (conf!=null) (writeText "config.def.h" conf);
> -    preBuild = optionalString (conf!=null) "cp ${configFile} config.def.h";
> +  installPhase = ''
> +    make PREFIX=$out install

I figure, when refactoring the layout, it is a good opportunity to clean up the code as well.
