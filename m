From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] routino: init at 3.2
Date: Thu, 28 Sep 2017 13:26:34 +0000
Message-ID: <29755.rc141616240@nixpkgs.nixlore.dev>
In-Reply-To: <29755.rc141603777@nixpkgs.nixlore.dev>
References: <29755@nixpkgs.nixlore.dev> <29755.rc141603777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29755#discussion_r141616240
X-GitHub-Login: orivej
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

Sorry, `prefix` indeed is not overridable with a make flag. I would try `substituteInPlace Makefile.conf --replace prefix=/usr/local prefix=$out`in the `postPatch` phase.
