From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Various window managers
Date: Wed, 13 May 2020 23:26:22 +0000
Message-ID: <87716.rc424786982@nixpkgs.nixlore.dev>
In-Reply-To: <87716.rc424174881@nixpkgs.nixlore.dev>
References: <87716@nixpkgs.nixlore.dev> <87716.rc424174881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87716#discussion_r424786982
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/smallwm/default.nix b/pkgs/applications/window-managers/smallwm/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeBuildInputs = [ doxygen graphviz ];
> +  buildInputs = [ libX11 libXrandr ];
> +
> +  dontConfigure = true;
> +
> +  makeFlags = [ "CC=${stdenv.cc}/bin/cc" "CXX=${stdenv.cc}/bin/c++" ];
> +
> +  postBuild = ''make doc'';

I didn't remember this flag. I will fix it.
