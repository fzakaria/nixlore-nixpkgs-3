From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Wed, 27 May 2020 18:38:05 +0000
Message-ID: <88767.rc431360855@nixpkgs.nixlore.dev>
In-Reply-To: <88767.rc429632727@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.rc429632727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r431360855
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/phoc/default.nix b/pkgs/applications/misc/phoc/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    gnome3.mutter
> +    wayland
> +    wlroots
> +  ];
> +
> +  NIX_CFLAGS_COMPILE = "-I${libdrm.dev}/include/libdrm/";
> +
> +  configurePhase = "meson build --prefix=$out";

But here it looks like we are trying to build wlroots from the subproject since it is an auto feature:

https://source.puri.sm/Librem5/phoc/-/blob/1ca2c9cfbf09f4b68de378bb97e0a17d3b75ef39/meson_options.txt#L2-3

So we need to pass `-Dembed-wlroots=no` to `mesonFlags`.
