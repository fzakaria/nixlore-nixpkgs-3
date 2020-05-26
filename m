From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Tue, 26 May 2020 14:13:52 +0000
Message-ID: <88767.rc430444839@nixpkgs.nixlore.dev>
In-Reply-To: <88767.rc429633084@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.rc429633084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r430444839
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    libxkbcommon
> +  ];
> +
> +  cargoSha256 = "1fkhj4i2l2hdk9wvld6ryvnm1mxfwx3s555r7n42pg9f5namn1sr";
> +
> +  NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
> +
> +  configurePhase = "meson . _build/";

Oh, did not notice this is `buildRustPackage`. In that case you need to set the phases to `null` to use the ones from `stdenv.mkDerivation`, see e.g. fractal expression:

https://github.com/NixOS/nixpkgs/blob/612d330c67e3b24625c2707edd0b29dfe08a8483/pkgs/applications/networking/instant-messengers/fractal/default.nix#L75-L79
