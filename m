From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gammu: 1.33.0 -> 1.38.2
Date: Mon, 03 Apr 2017 12:39:26 +0000
Message-ID: <24582.rc109405905@nixpkgs.nixlore.dev>
In-Reply-To: <24582.patch.c4d80e43af47@nixpkgs.nixlore.dev>
References: <24582@nixpkgs.nixlore.dev> <24582.patch.c4d80e43af47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24582#discussion_r109405905
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gammu/default.nix b/pkgs/applications/misc/gammu/default.nix
> @@ -8,14 +8,16 @@ with stdenv.lib;
> [...]
> +    rev = "49b0b19f59c740817a9582303b8814d8488dc725";
> +    sha256 = "0nxb4k1lfsmfiricjfnyx5wdmw84sj3skxrsdkvrbimz2kz0qzs6";
>    };
>  
> -  patches = [ ./bashcomp-dir.patch ];
> +  patches = [ ./bashcomp-dir.patch ./systemd.patch ];
>  
>    buildInputs = [ python pkgconfig cmake bluez libusb1 curl gettext sqlite libiconv ]

Pkgconfig cmake goes in nativeBuildInputs
