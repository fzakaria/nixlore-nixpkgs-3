From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: fix build on darwin
Date: Thu, 18 Jul 2019 19:14:30 +0000
Message-ID: <65010.rc305074589@nixpkgs.nixlore.dev>
In-Reply-To: <65010.patch.95fadbc06d33@nixpkgs.nixlore.dev>
References: <65010@nixpkgs.nixlore.dev> <65010.patch.95fadbc06d33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65010#discussion_r305074589
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxkbcommon/default.nix b/pkgs/development/libraries/libxkbcommon/default.nix
> @@ -20,6 +20,12 @@ stdenv.mkDerivation rec {
>      "-Dx-locale-root=${libX11.out}/share/X11/locale"
>    ];
>  
> +  # Remove example program which fail on Darwin
> +  postPatch = if stdenv.isDarwin then ''
> +    substituteInPlace meson.build \
> +      --replace "executable('rmlvo-to-keymap', 'test/rmlvo-to-keymap.c', dependencies: test_dep)" ""

Can we get a patch upstream like?

```meson
# Uses a program in glib that's not available for darwin
if build_machine.system() != 'darwin'
    executable('rmlvo-to-keymap', 'test/rmlvo-to-keymap.c', dependencies: test_dep)
endif
```
