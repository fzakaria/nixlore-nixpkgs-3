From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] icedtea_web: 1.7.1 -> 1.8.3 (fixes CVE-2019-10185, CVE-2019-10181, CVE-2019-10182)
Date: Tue, 13 Aug 2019 21:44:08 +0000
Message-ID: <66422.rc313626515@nixpkgs.nixlore.dev>
In-Reply-To: <66422.rc313620839@nixpkgs.nixlore.dev>
References: <66422@nixpkgs.nixlore.dev> <66422.rc313620839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66422#discussion_r313626515
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/icedtea-web/default.nix b/pkgs/development/compilers/icedtea-web/default.nix
> @@ -1,38 +1,64 @@
> [...]
> +    rev = name;
> +    sha256 = "0bm5k11i2vgb54ch1bawsmjbwnqnp04saadwm2f2mggmmdc6b1qq";
>    };
>  
> -  nativeBuildInputs = [ pkgconfig bc perl ];
> -  buildInputs = [ gtk2 xulrunner zip npapi_sdk ];
> +  nativeBuildInputs = [ autoreconfHook pkgconfig bc ];
> +  buildInputs = [ cargo rustc gtk2 xulrunner zip npapi_sdk ];

`gtk2` propagates `glib`. So yes `glib` would make sense.

It appears it's dependency on `gtk` was removed in https://github.com/AdoptOpenJDK/IcedTea-Web/commit/c7aae0e400daf2939338963159038c9d07b5037b
