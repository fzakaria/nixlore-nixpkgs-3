From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: fix darwin build
Date: Fri, 21 Jun 2019 22:36:47 +0000
Message-ID: <63627.rc296413034@nixpkgs.nixlore.dev>
In-Reply-To: <63627.patch.2962730b88aa@nixpkgs.nixlore.dev>
References: <63627@nixpkgs.nixlore.dev> <63627.patch.2962730b88aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63627#discussion_r296413034
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
> @@ -41,18 +42,20 @@ stdenv.mkDerivation rec {
> [...]
> -    "-Dauto_features=enabled"
> +    # "-Dauto_features=enabled"
>      "-Ddbghelp=disabled" # not needed as we already provide libunwind and libdw, and dbghelp is a fallback to those
>      "-Dexamples=disabled" # requires many dependencies and probably not useful for our users
> -  ];
> +  ]
> +    # darwin.libunwind doesn't have pkgconfig definitions so meson doesn't detect it.
> +    ++ stdenv.lib.optional stdenv.isDarwin "-DHAVE_UNWIND=1";

Are you sure this does anything? I do not think meson supports passing compiler flags like this.
