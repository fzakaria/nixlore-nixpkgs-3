From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libinput update
Date: Tue, 26 Sep 2017 07:00:30 +0000
Message-ID: <29784.rc140971080@nixpkgs.nixlore.dev>
In-Reply-To: <29784.rc140967278@nixpkgs.nixlore.dev>
References: <29784@nixpkgs.nixlore.dev> <29784.rc140967278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29784#discussion_r140971080
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -18,7 +18,11 @@ python3Packages.buildPythonApplication rec {
>      popd
>    '';
>  
> -  setupHook = ./setup-hook.sh;
> +  postPatch = ''
> +    sed -i -e 's|e.fix_rpath(install_rpath)||' mesonbuild/scripts/meson_install.py

Have you checked how if removing breaks other projects depending on this? I am also a bit concerned, because it is also used outside of nixpkgs.
