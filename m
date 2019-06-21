From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: fix darwin build
Date: Fri, 21 Jun 2019 22:41:14 +0000
Message-ID: <63627.rc296413780@nixpkgs.nixlore.dev>
In-Reply-To: <63627.rc296413034@nixpkgs.nixlore.dev>
References: <63627@nixpkgs.nixlore.dev> <63627.rc296413034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63627#discussion_r296413780
X-GitHub-Login: LnL7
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

Yeah, it only worked because of the accidental change above. The problem is that the apple libunwind sources don't contain pkgconfig definitions, I'm not very familiar with meson but we just need a way to to tell it to enable without checking.
