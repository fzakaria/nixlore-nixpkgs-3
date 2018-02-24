From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geeqie: 1.3 -> 1.4
Date: Sat, 24 Feb 2018 15:14:51 +0000
Message-ID: <35462.rc170423607@nixpkgs.nixlore.dev>
In-Reply-To: <35462.patch.a3f856b85dba@nixpkgs.nixlore.dev>
References: <35462@nixpkgs.nixlore.dev> <35462.patch.a3f856b85dba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35462#discussion_r170423607
X-GitHub-Login: jtojnar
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

I think you are supposed to add `NOCONFIGURE=1` before `./autogen.sh`. That way configuration will actually be done during `configurePhase`.
