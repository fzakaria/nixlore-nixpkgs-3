From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] routino: init at 3.2
Date: Thu, 28 Sep 2017 13:07:23 +0000
Message-ID: <29755.rc141611399@nixpkgs.nixlore.dev>
In-Reply-To: <29755.rc141603777@nixpkgs.nixlore.dev>
References: <29755@nixpkgs.nixlore.dev> <29755.rc141603777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29755#discussion_r141611399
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

I could indeed do `installFlags = [ "DESTDIR=$out" ];`.
But nevertheless, the install target creates a directory `$out/usr/local` from which I can move the content to `$out` in the `postInstall` phase.
