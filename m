From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycdb: init at 0.7.8
Date: Tue, 05 Feb 2019 22:17:39 +0000
Message-ID: <55279.rc254069409@nixpkgs.nixlore.dev>
In-Reply-To: <55279.patch.10de850595f7@nixpkgs.nixlore.dev>
References: <55279@nixpkgs.nixlore.dev> <55279.patch.10de850595f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55279#discussion_r254069409
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tinycdb/default.nix b/pkgs/development/libraries/tinycdb/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  installPhase = ''
> +    make install
> +    mkdir -p $lib/lib $dev/lib $out/bin
> +    cp libcdb.so* $lib/lib
> +    cp cdb-shared $out/bin/cdb
> +    mv $out/lib/libcdb.a $dev/lib
> +    rmdir $out/lib
> +  '';

Maybe install header files as well ?
