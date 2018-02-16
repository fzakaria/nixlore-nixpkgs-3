From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] caprice32 : init at unstable-2018-02-10
Date: Fri, 16 Feb 2018 19:14:41 +0000
Message-ID: <35008.rc168846073@nixpkgs.nixlore.dev>
In-Reply-To: <35008.patch.95ef2ccb7f10@nixpkgs.nixlore.dev>
References: <35008@nixpkgs.nixlore.dev> <35008.patch.95ef2ccb7f10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35008#discussion_r168846073
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/caprice32/default.nix b/pkgs/misc/emulators/caprice32/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    license = licenses.gpl2;
> +    maintainers = [ maintainers.genesis ];
> +    platforms = platforms.linux;
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ libpng SDL freetype zlib ];
> +  makeFlags = [ "GIT_HASH=$(src.rev)" "DESTDIR=$(out)" "prefix=/"];

I wonder if `GIT_HASH=$(src.rev)` will really work as expected ... I suggest using `GIT_HASH=${src.rev}` instead.
