From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] loadlibrary: init at 2551be
Date: Wed, 24 May 2017 22:09:05 +0000
Message-ID: <26074.rc118377464@nixpkgs.nixlore.dev>
In-Reply-To: <26074.patch.d4372617d02e@nixpkgs.nixlore.dev>
References: <26074@nixpkgs.nixlore.dev> <26074.patch.d4372617d02e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26074#discussion_r118377464
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/loadlibrary/default.nix b/pkgs/tools/misc/loadlibrary/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    mkdir -p $out/bin
> +    cp mpclient $out/bin/
> +  '';
> +
> +  meta = with stdenv_32bit.lib; {
> +    homepage = "https://github.com/taviso/loadlibrary";
> +    description = "Porting Windows Dynamic Link Libraries to Linux";
> +    platforms = platforms.unix;

Unix means also osx, are you sure? You can also use `platforms.linux`.
