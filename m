From: "kquick" <kquick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yices library: enable full functionality by adding libpoly polynomial library and fix soname linking.
Date: Fri, 07 Jul 2017 20:16:21 +0000
Message-ID: <27197.rc126236060@nixpkgs.nixlore.dev>
In-Reply-To: <27197.rc126090326@nixpkgs.nixlore.dev>
References: <27197@nixpkgs.nixlore.dev> <27197.rc126090326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27197#discussion_r126236060
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/yices/default.nix b/pkgs/applications/science/logic/yices/default.nix
> @@ -1,26 +1,32 @@
> [...]
>    doCheck = true;
>  
> -  installPhase = ''make install LDCONFIG=true'';
> +  # Includes a fix for the embedded soname being libyices.so.2.5, but
> +  # only installing the libyices.so.2.5.1 file.
> +  installPhase = ''
> +      make install LDCONFIG=true
> +      (cd $out/lib && ln -s -f libyices.so.2.5.1 libyices.so.2.5)

Agreed.  I've submitted a bug report email upstream, and hopefully this fix can be removed in relation to a future release.
