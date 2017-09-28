From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] routino: init at 3.2
Date: Thu, 28 Sep 2017 13:22:15 +0000
Message-ID: <29755.rc141615086@nixpkgs.nixlore.dev>
In-Reply-To: <29755.rc141603777@nixpkgs.nixlore.dev>
References: <29755@nixpkgs.nixlore.dev> <29755.rc141603777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29755#discussion_r141615086
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/routino/default.nix b/pkgs/tools/misc/routino/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  nativeBuildInputs = [ perl ];
> +  buildInputs = [ zlib bzip2 ];
> +
> +  installPhase = ''
> +    make DESTDIR="$out" install
> +    mv $out/usr/local/* $out
> +    rmdir $out/usr/local $out/usr
> +  '';

You're absolutely right, but `makeFlags = [ "prefix=$out" ];` won't work.
For some strange reason, you need `"prefix=$(out)"`.
