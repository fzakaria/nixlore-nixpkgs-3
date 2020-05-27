From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Wed, 27 May 2020 21:42:08 +0000
Message-ID: <88767.rc431459156@nixpkgs.nixlore.dev>
In-Reply-To: <88767.patch.683e9e4ab5e4@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.patch.683e9e4ab5e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r431459156
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/phoc/default.nix b/pkgs/applications/misc/phoc/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    gnome3.mutter
> +    wayland
> +    wlroots
> +  ];
> +
> +  NIX_CFLAGS_COMPILE = "-I${libdrm.dev}/include/libdrm/";
> +
> +  dontUseCmakeConfigure = true;

That should not be necessary any more, now that we do not have a cmake dependency.
