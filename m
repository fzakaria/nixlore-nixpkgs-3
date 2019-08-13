From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] icedtea_web: 1.7.1 -> 1.8.3 (fixes CVE-2019-10185, CVE-2019-10181, CVE-2019-10182)
Date: Tue, 13 Aug 2019 21:39:12 +0000
Message-ID: <66422.rc313624772@nixpkgs.nixlore.dev>
In-Reply-To: <66422.rc313620839@nixpkgs.nixlore.dev>
References: <66422@nixpkgs.nixlore.dev> <66422.rc313620839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66422#discussion_r313624772
X-GitHub-Login: stefano-m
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

Apparently it is. This is what happens if I remove `gtk2`:

```
checking for glib-2.0... no
configure: error: Package requirements (glib-2.0) were not met:

No package 'glib-2.0' found

Consider adjusting the PKG_CONFIG_PATH environment variable if you
installed software in a non-standard prefix.

Alternatively, you may set the environment variables GLIB_CFLAGS
and GLIB_LIBS to avoid the need to call pkg-config.
See the pkg-config man page for more details.
```

but using `glib` instead of `gtk2` works. Would that be better?
