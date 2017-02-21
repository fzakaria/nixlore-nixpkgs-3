From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Hiawatha: Init at 10.5
Date: Tue, 21 Feb 2017 10:09:26 +0000
Message-ID: <22916.rc102171732@nixpkgs.nixlore.dev>
In-Reply-To: <22916.patch.3409165b9704@nixpkgs.nixlore.dev>
References: <22916@nixpkgs.nixlore.dev> <22916.patch.3409165b9704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22916#discussion_r102171732
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/hiawatha/default.nix b/pkgs/servers/http/hiawatha/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +               ( if enableToolkit then "-DENABLE_TOOLKIT=on" else "-DENABLE_TOOLKIT=off" )
> +               
> +             ];
> +
> +meta = with stdenv.lib; {
> +  description = "An advanced and secure webserver";
> +  license = licenses.gpl2;
> +  homepage = "https://www.hiawatha-webserver.org";

Could you add yourself as a maintainer? You need to include your details in /lib/maintainers.nix too.
