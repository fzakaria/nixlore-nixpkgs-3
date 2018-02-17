From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxscale: init at 2.1.17
Date: Sat, 17 Feb 2018 20:25:13 +0000
Message-ID: <33835.rc168931972@nixpkgs.nixlore.dev>
In-Reply-To: <33835.rc168931315@nixpkgs.nixlore.dev>
References: <33835@nixpkgs.nixlore.dev> <33835.rc168931315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33835#discussion_r168931972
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

This method does not work for binary files:
`ldd /nix/store/m22fbx7l1g5s3s3y5lnb1p3b196bxyn5-maxscale-2.1.13/bin/maxscale`                                                                                                                                                                                 
`not a dynamic executable`
