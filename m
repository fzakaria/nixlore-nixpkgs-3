From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] webbrowser: init at 29.0.0rc1
Date: Sat, 30 May 2020 15:30:41 +0000
Message-ID: <88012.rc432864016@nixpkgs.nixlore.dev>
In-Reply-To: <88012.patch.aeaa93c7e705@nixpkgs.nixlore.dev>
References: <88012@nixpkgs.nixlore.dev> <88012.patch.aeaa93c7e705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88012#discussion_r432864016
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/webbrowser/default.nix b/pkgs/applications/networking/browsers/webbrowser/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    # Need to modify it
> +    chmod 644 $MOZCONFIG
> +
> +    sed -i "s:mk_add_options PYTHON=/usr/bin/python2:mk_add_options PYTHON=${python2}/bin/python2:g" $MOZCONFIG
> +    sed -i 's:mk_add_options AUTOCONF=/usr/bin/autoconf-2.13:mk_add_options AUTOCONF=${autoconf213}/bin/autoconf:g' $MOZCONFIG
> +    sed -i 's:ac_add_options --x-libraries=/usr/lib:ac_add_options --x-libraries=${lib.makeLibraryPath [ xorg.libX11 ]}:g' $MOZCONFIG
> +    sed -i 's:_BUILD_64=1:_BUILD_64=${lib.optionalString stdenv.hostPlatform.is64bit "1"}:g' $MOZCONFIG
> +    sed -i 's:mk_add_options MOZ_OBJDIR=/home/$USER/build/wbbuild/::g' $MOZCONFIG

I think `substituteInPlace` (see the [manual](https://nixos.org/nixpkgs/manual/#ssec-stdenv-functions)) would be more readable than `sed` :)
