From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postman: init at 5.5.2
Date: Sat, 10 Feb 2018 00:56:54 +0000
Message-ID: <34681.rc167381117@nixpkgs.nixlore.dev>
In-Reply-To: <34681.patch.63a4cbfb4308@nixpkgs.nixlore.dev>
References: <34681@nixpkgs.nixlore.dev> <34681.patch.63a4cbfb4308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34681#discussion_r167381117
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/share/postman
> +    cp -R * $out/share/postman
> +    mkdir -p $out/bin
> +    ln -s $out/share/postman/Postman $out/bin/postman
> +
> +    # fix the path in the desktop file

you should remove the commented out lines
