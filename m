From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swappy: Init at 1.2.1
Date: Fri, 26 Jun 2020 15:40:23 +0000
Message-ID: <81116.rc446260417@nixpkgs.nixlore.dev>
In-Reply-To: <81116.patch.a04e96d9387a@nixpkgs.nixlore.dev>
References: <81116@nixpkgs.nixlore.dev> <81116.patch.a04e96d9387a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81116#discussion_r446260417
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/swappy/default.nix b/pkgs/applications/misc/swappy/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1dk5q1f71n5zs2xximpwi2jfdznqwvjrprxi7clqc077nqv48s1j";
> +  };
> +
> +  nativeBuildInputs = [ glibc.dev ];
> +
> +  buildInputs = [ meson ninja pkgconfig cmake scdoc gio-sharp libnotify gtk pango cairo wayland];
> +

~It builds with this change:~

```suggestion

  preConfigure = ''
    sed -i "s#gio/gunixoutputstream.h#gio-unix-2.0/gio/gunixoutputstream.h#" src/pixbuf.c
  '';

```
