From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] remarkable-mouse: init at 5.2.1
Date: Sun, 17 May 2020 23:10:54 +0000
Message-ID: <85899.rc426315400@nixpkgs.nixlore.dev>
In-Reply-To: <85899.rc414521710@nixpkgs.nixlore.dev>
References: <85899@nixpkgs.nixlore.dev> <85899.rc414521710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85899#discussion_r426315400
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/screeninfo/default.nix b/pkgs/development/python-modules/screeninfo/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  '' + ''
> +    substituteInPlace screeninfo/enumerators/xinerama.py \
> +      --replace "load_library(\"X11\")" "ctypes.cdll.LoadLibrary(\"${libX11}/lib/libX11.so\")" \
> +      --replace "load_library(\"Xinerama\")" "ctypes.cdll.LoadLibrary(\"${libXinerama}/lib/libXinerama.so\")"
> +    substituteInPlace screeninfo/enumerators/xrandr.py \
> +      --replace "load_library(\"X11\")" "ctypes.cdll.LoadLibrary(\"${libX11}/lib/libX11.so\")" \
> +      --replace "load_library(\"Xrandr\")" "ctypes.cdll.LoadLibrary(\"${libXrandr}/lib/libXrandr.so\")"
> +  '';

I could patch the `load_library` function in `utils.py`, but it felt neater to me to just use `substituteInPlace` as those libraries are highly unlikely to appear anywhere except in the files which get patched
