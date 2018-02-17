From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxscale: init at 2.1.17
Date: Sat, 17 Feb 2018 20:40:33 +0000
Message-ID: <33835.rc168932293@nixpkgs.nixlore.dev>
In-Reply-To: <33835.rc168931315@nixpkgs.nixlore.dev>
References: <33835@nixpkgs.nixlore.dev> <33835.rc168931315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33835#discussion_r168932293
X-GitHub-Login: Izorkin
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

changed to - 
`patchelf --set-rpath "$(patchelf --print-rpath "$out/bin/maxscale"):$out/lib/maxscale" "$out/bin/maxscale"`
Not worked - 
`ldd /nix/store/hn0lnffvfzqy0bnlmh30kgvxr7w8sxrq-maxscale-2.1.13/bin/maxscale`
`        not a dynamic executable`
