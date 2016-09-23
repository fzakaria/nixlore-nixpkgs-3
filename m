From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: qt5 development tools are not found
Date: Fri, 23 Sep 2016 14:59:52 +0000
Message-ID: <18871.rc80262128@nixpkgs.nixlore.dev>
In-Reply-To: <18871.rc80229866@nixpkgs.nixlore.dev>
References: <18871@nixpkgs.nixlore.dev> <18871.rc80229866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18871#discussion_r80262128
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mkvtoolnix/default.nix b/pkgs/applications/video/mkvtoolnix/default.nix
> @@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
>      expat
>      file xdg_utils boost libebml zlib
>      libmatroska libogg libvorbis flac
> -    (optional withGUI qt5.qtbase)
> +    (optional withGUI qt5.qtbase.dev)
>    ];

It is not clear to me yet why the derivation works with

```
  buildInputs = [
    expat file xdg_utils boost libebml zlib libmatroska libogg
    libvorbis flac
    (optional withGUI qt5.qtbase.dev)
  ];
```

as well as with

```
  buildInputs = [
    expat file xdg_utils boost libebml zlib libmatroska libogg
    libvorbis flac
  ] ++ optional withGUI qt5.qtbase;
```

but does not work with

```
  buildInputs = [
    expat file xdg_utils boost libebml zlib libmatroska libogg
    libvorbis flac
    (optional withGUI qt5.qtbase)
  ];
```

Considering the explanations given by @dezgeg and @rnhmjoj, I think it should not work in the first solution either. Would it be related to the fact that the `qt5.qtbase` has **multiple outputs** and is used with `optional`?

Anyway, the nix expression is fixed now and works for me.
