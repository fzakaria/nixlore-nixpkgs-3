From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] remarkable-mouse: init at 5.2.1
Date: Fri, 24 Apr 2020 12:02:26 +0000
Message-ID: <85899.rc414521710@nixpkgs.nixlore.dev>
In-Reply-To: <85899.patch.92570e6b4c25@nixpkgs.nixlore.dev>
References: <85899@nixpkgs.nixlore.dev> <85899.patch.92570e6b4c25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85899#discussion_r414521710
X-GitHub-Login: flokli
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

`load_library` is defined in `utils.py`, and is basically just a wrapper around

```py
path = ctypes.util.find_library(name)
return ctypes.cdll.LoadLibrary(path)
```

On Linux, this uses `dlopen`, so if you just `wrapProgram` the binaries to add `libX11` and `libXrandr`'s lib path to `LD_LIBRARY_PATH`, these libraries should be found even without patching the source.
