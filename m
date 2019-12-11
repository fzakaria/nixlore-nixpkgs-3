From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hopper: fix libxml2 dynamic linking issue
Date: Wed, 11 Dec 2019 19:04:44 +0000
Message-ID: <75522.rc356778981@nixpkgs.nixlore.dev>
In-Reply-To: <75522.rc356759787@nixpkgs.nixlore.dev>
References: <75522@nixpkgs.nixlore.dev> <75522.rc356759787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75522#discussion_r356778981
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/hopper/default.nix b/pkgs/development/tools/analysis/hopper/default.nix
> @@ -1,6 +1,21 @@
> [...]
> +    zlib
> +    xlibs.libX11.out
> +    xorg_sys_opengl.out
> +    xlibs.libXrender.out
> +    gcc-unwrapped.lib
> +  ];
> +
> +in mkDerivation rec {

Hmm, https://github.com/NixOS/nixpkgs/pull/71089 is still not merged. I would suggest following it anyway so that we do not have to change it back soon  after.
