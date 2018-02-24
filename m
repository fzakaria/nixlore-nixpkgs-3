From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geeqie: 1.3 -> 1.4
Date: Sat, 24 Feb 2018 16:09:12 +0000
Message-ID: <35462.rc170424988@nixpkgs.nixlore.dev>
In-Reply-To: <35462.rc170423607@nixpkgs.nixlore.dev>
References: <35462@nixpkgs.nixlore.dev> <35462.rc170423607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35462#discussion_r170424988
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/geeqie/default.nix b/pkgs/applications/graphics/geeqie/default.nix
> @@ -1,23 +1,24 @@
> [...]
>    };
>  
> -  preConfigure = "./autogen.sh";
> +  # Do not build the changelog as this requires markdown.
> +  patches = [ ./geeqie-no-changelog.patch ];
>  
> -  configureFlags = [ "--enable-gps" ];
> +  preConfigure = "./autogen.sh";

Looks like it. The `--enable-gps` flag however was renamed and enabled by default anyway which is why I removed it. It would be probably best to still add `NOCONFIGURE` in case someone would want to enable or disable a feature in the future.
