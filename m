From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl support for polkit, add elogind
Date: Tue, 29 Oct 2019 00:49:41 +0000
Message-ID: <72057.rc339853874@nixpkgs.nixlore.dev>
In-Reply-To: <72057.patch.1ca49b80cb97@nixpkgs.nixlore.dev>
References: <72057@nixpkgs.nixlore.dev> <72057.patch.1ca49b80cb97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72057#discussion_r339853874
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/elogind/default.nix b/pkgs/applications/misc/elogind/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    python3Packages.lxml # fixes: man/meson.build:111:0: ERROR: Could not execute command "/build/source/tools/xml_helper.py".
> +  ];
> +
> +  buildInputs =
> +    if enableSystemd then [udev] else [eudev];
> +
> +  preConfigure = ''
> +    patchShebangs .

ref. cross-compilation, you may patch a program that will end up on the host with the build time bash etc. Better to patch things individually.
