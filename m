From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sounddevice: fixed portaudio library path
Date: Fri, 06 Jul 2018 13:41:10 +0000
Message-ID: <43083.rc200656535@nixpkgs.nixlore.dev>
In-Reply-To: <43083.patch.9a7e0a5eb570@nixpkgs.nixlore.dev>
References: <43083@nixpkgs.nixlore.dev> <43083.patch.9a7e0a5eb570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43083#discussion_r200656535
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sounddevice/default.nix b/pkgs/development/python-modules/sounddevice/default.nix
> @@ -8,20 +8,23 @@
> [...]
>    propagatedBuildInputs = [ cffi numpy portaudio ];
>  
>    # No tests included nor upstream available.
>    doCheck = false;
>  
> -  prePatch = ''
> -    substituteInPlace src/sounddevice.py --replace "'portaudio'" "'${portaudio}/lib/libportaudio.so.2'"
> +  patches = [ ./fix-portaudio-library-path.patch ];

You should use `substituteAll` here instead of an additional `postPatch` phase. Have a look at e.g. https://github.com/NixOS/nixpkgs/blob/a44d33aac12a24914cb35740fd8f256f2ee9c1bc/pkgs/applications/networking/syncthing-gtk/default.nix#L34-L44
