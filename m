From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yices library: enable full functionality by adding libpoly polynomial library and fix soname linking.
Date: Fri, 07 Jul 2017 08:04:41 +0000
Message-ID: <27197.rc126090326@nixpkgs.nixlore.dev>
In-Reply-To: <27197.patch.6387a7ec8bd6@nixpkgs.nixlore.dev>
References: <27197@nixpkgs.nixlore.dev> <27197.patch.6387a7ec8bd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27197#discussion_r126090326
X-GitHub-Login: 0xABAB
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

This looks like something upstream could use.
