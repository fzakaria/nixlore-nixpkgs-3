From: "masipcat" <masipcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Wed, 27 May 2020 18:05:37 +0000
Message-ID: <88767.rc431342565@nixpkgs.nixlore.dev>
In-Reply-To: <88767.rc429632727@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.rc429632727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r431342565
X-GitHub-Login: masipcat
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

removing `cmake` and trying again removing the custom phases produces this error:
```
...

Library m found: YES
Git program not found.
Subproject  subprojects/wlroots is buildable: NO (disabling)

meson.build:50:8: ERROR: Problem encountered: Wlroots subproject not found but enabled
```
