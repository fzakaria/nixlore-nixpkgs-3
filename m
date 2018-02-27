From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Tue, 27 Feb 2018 17:47:59 +0000
Message-ID: <30882.rc171008399@nixpkgs.nixlore.dev>
In-Reply-To: <30882.rc156401086@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev> <30882.rc156401086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#discussion_r171008399
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnfsidmap/default.nix b/pkgs/development/libraries/libnfsidmap/default.nix
> @@ -2,16 +2,18 @@
> [...]
>    };
>  
> -  preConfigure =
> -    ''
> -      configureFlags="--with-pluginpath=$out/lib/libnfsidmap"
> -    '';
> +  configureFlags = [
> +    "--with-pluginpath=$out/lib/libnfsidmap"

Thanks! Fixed.
