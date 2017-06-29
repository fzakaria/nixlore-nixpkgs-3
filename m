From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mergerfs: 2.16.1 -> 2.22.1
Date: Thu, 29 Jun 2017 00:55:20 +0000
Message-ID: <26929.rc124691493@nixpkgs.nixlore.dev>
In-Reply-To: <26929.rc124679938@nixpkgs.nixlore.dev>
References: <26929@nixpkgs.nixlore.dev> <26929.rc124679938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26929#discussion_r124691493
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/mergerfs/default.nix b/pkgs/tools/filesystems/mergerfs/default.nix
> @@ -1,18 +1,19 @@
> [...]
> -    sha256 = "12fqgk54fnnibqiq82p4g2k6qnw3iy6dd64csmlf73yi67za5iwf";
> +    sha256 = "1rw9jxzryn687ivfis44aaflqhk77arm71q8hzlrs8lnjk83fn20";
>      deepClone = true;
> +    leaveDotGit = true;
>    };
>  
> -  buildInputs = [ fuse pkgconfig which attr pandoc git ];
> +  buildInputs = [ fuse pkgconfig which attr pandoc git autoconf automake libiconv libtool gettext ];

I realized that since 2.22.0 `mergerfs` comes bundled with `fuse` which is why Autoconf et al. are now necessary. This however means that the `autoreconfHook` cannot be applied here because `mergerfs` itself does not use it as it is only needed for `fuse`.
