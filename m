From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3ipc: 1.6.0 -> 2.1.1
Date: Mon, 17 Feb 2020 02:51:44 +0000
Message-ID: <78783.rc379966700@nixpkgs.nixlore.dev>
In-Reply-To: <78783.patch.0e0ea456a527@nixpkgs.nixlore.dev>
References: <78783@nixpkgs.nixlore.dev> <78783.patch.0e0ea456a527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78783#discussion_r379966700
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/i3ipc/default.nix b/pkgs/development/python-modules/i3ipc/default.nix
> @@ -1,24 +1,33 @@
> [...]
> +  FONTCONFIG_FILE = fontsConf; # Fontconfig error: Cannot load default config file
> +  checkInputs = [ coreutils pytest xdpyinfo pytest-asyncio pytest-xvfb xorgserver i3 xlib ];
>  
> -  propagatedBuildInputs = [ enum-compat ];
>  
> -  checkInputs = [ xorgserver pytest i3 ];
> +  checkPhase = ''
> +    substituteInPlace test/i3.config --replace /bin/true ${coreutils}/bin/true

more appropriate as part of patchphase
```suggestion
postPatch = ''
    substituteInPlace test/i3.config \
      --replace /bin/true ${coreutils}/bin/true
'';
```
