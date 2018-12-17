From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprint: update packages
Date: Mon, 17 Dec 2018 18:10:21 +0000
Message-ID: <52092.rc242257167@nixpkgs.nixlore.dev>
In-Reply-To: <52092.rc242229579@nixpkgs.nixlore.dev>
References: <52092@nixpkgs.nixlore.dev> <52092.rc242229579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52092#discussion_r242257167
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint/default.nix b/pkgs/development/libraries/libfprint/default.nix
> @@ -1,22 +1,29 @@
> [...]
> -    sha256 = "1wzi12zvdp8sw3w5pfbd9cwz6c71627bkr88rxv6gifbyj6fwgl6";
> +    url = "https://gitlab.freedesktop.org/libfprint/libfprint/uploads/82ba3cef5bdf72997df711eacdb13c0f/libfprint-${version}.tar.xz";
> +    sha256 = "16r4nl40y0jri57jiqmdz4s87byblx22lbhyvqpljd6mqm5rg187";
>    };
>  
> -  buildInputs = [ libusb pixman glib nss nspr gdk_pixbuf ];
> -  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ libusb pixman glib nss gtk3 libX11 libXv ];

@c0bw3b 
Dropped dependance on X11 libraries, but retained dependance on gtk3 since its needed to build demo.
`fprint_demo` package is obsoleted and replaced by `${pkgs.libfprint}/bin/gtk-libfprint-test` which is useful to test whether sensor works correctly and how to exactly scroll finger.
