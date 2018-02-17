From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxscale: init at 2.1.17
Date: Sat, 17 Feb 2018 19:55:01 +0000
Message-ID: <33835.rc168931315@nixpkgs.nixlore.dev>
In-Reply-To: <33835.patch.125ed8d98fac@nixpkgs.nixlore.dev>
References: <33835@nixpkgs.nixlore.dev> <33835.patch.125ed8d98fac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33835#discussion_r168931315
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/maxscale/default.nix b/pkgs/tools/networking/maxscale/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +
> +  CFLAGS = "-std=gnu99";
> +
> +  enableParallelBuilding = true;
> +
> +  postInstall = ''
> +    patchelf --set-rpath ${libPath1}:${mariadb.connector-c}/lib/mariadb:$out/lib/maxscale $out/bin/dbfwchk
> +    patchelf --set-rpath ${libPath2}:$out/lib/maxscale $out/bin/maxadmin

I wonder, is the primary goal here to *add* `$out/lib/...` to the rpath? If so I think you could profitably change these calls to include `patchelf --print-rpath ...` instead of specifying the libpath yourself.
