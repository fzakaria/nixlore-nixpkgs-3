From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Darktable, dependencies
Date: Mon, 07 Nov 2016 05:57:22 +0000
Message-ID: <20220.rc86716674@nixpkgs.nixlore.dev>
In-Reply-To: <20220.patch.f4e27735678f@nixpkgs.nixlore.dev>
References: <20220@nixpkgs.nixlore.dev> <20220.patch.f4e27735678f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20220#discussion_r86716674
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgphoto2/default.nix b/pkgs/development/libraries/libgphoto2/default.nix
> @@ -1,21 +1,24 @@
> [...]
>        + "/debian/patches/libjpeg_turbo_1.5.0_fix.patch?id=8ce79a2a02d";
> -    sha256 = "114iyhk6idxz2jhnzpf1glqm6d0x0y8cqfpqxz9i96q9j7x3wwin";
> +    sha256 = "1zclgg20nv4krj8gigq3ylirxqiv1v8p59cfji041m156hy80gy2";
>    })];
>  
>    nativeBuildInputs = [ pkgconfig gettext ];
> -  buildInputs = [ libtool libjpeg libusb1 ];
> +  buildInputs = [ libtool libjpeg libusb1 autoreconfHook ];

`autoreconfHook` should be in `nativeBuildInputs`.
