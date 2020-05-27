From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Wed, 27 May 2020 21:52:11 +0000
Message-ID: <88767.rc431463897@nixpkgs.nixlore.dev>
In-Reply-To: <88767.patch.683e9e4ab5e4@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.patch.683e9e4ab5e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r431463897
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/phoc/default.nix b/pkgs/applications/misc/phoc/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    wlroots
> +  ];
> +
> +  NIX_CFLAGS_COMPILE = "-I${libdrm.dev}/include/libdrm/";
> +
> +  dontUseCmakeConfigure = true;
> +
> +  mesonFlags = ["-Dembed-wlroots=disabled"];

I think we need to report this upstream as improper use of meson features. Either they should switch to a boolean, or use the opposite (like `system-wlroots`) so that `-Dauto_features=enabled` works as excepted. https://mesonbuild.com/Build-options.html#features
