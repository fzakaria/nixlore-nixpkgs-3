From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Phosh - Mobile-friendly replacement for the GNOME shell
Date: Sat, 02 May 2020 18:13:11 +0000
Message-ID: <72715.c622993416@nixpkgs.nixlore.dev>
In-Reply-To: <72715@nixpkgs.nixlore.dev>
References: <72715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72715#issuecomment-622993416
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@masipcat  Few things I noticed:

1. These are the default phases so you can remove them:

```nix
  configurePhase = "meson build --prefix=$out";
  buildPhase = "ninja -C build";
  installPhase = "ninja -C build install";
```

2. Meson can use `cmake` for finding dependencies but it is generally not necessary.

3. I could not build phoc on account of it not being able to find wlroots but I would guess the `gschemas.compiled` file is not generated. Maybe try adding

```
  postInstall = ''
    glib-compile-schemas "$out"/share/glib-2.0/schemas
  '';
```

I am beginning to lean torwards setting `DESTDIR=/` and creating a setup hook to compile the schemas automatically but until then, we will need to do that manually.
