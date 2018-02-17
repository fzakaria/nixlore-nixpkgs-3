From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxscale: init at 2.1.17
Date: Sat, 17 Feb 2018 20:30:14 +0000
Message-ID: <33835.rc168932111@nixpkgs.nixlore.dev>
In-Reply-To: <33835.rc168931315@nixpkgs.nixlore.dev>
References: <33835@nixpkgs.nixlore.dev> <33835.rc168931315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33835#discussion_r168932111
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

Well, rpath wouldn't work at all then. See https://github.com/NixOS/nixpkgs/blob/8de132f52da85ee273823c1c89c1be8b5670b906/pkgs/applications/backup/deja-dup/default.nix#L53 for an example of what I'm talking about.
