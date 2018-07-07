From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sounddevice: fixed portaudio library path
Date: Sat, 07 Jul 2018 16:32:22 +0000
Message-ID: <43083.rc200816728@nixpkgs.nixlore.dev>
In-Reply-To: <43083.rc200656535@nixpkgs.nixlore.dev>
References: <43083@nixpkgs.nixlore.dev> <43083.rc200656535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43083#discussion_r200816728
X-GitHub-Login: c0deaddict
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

Thanks for your feedback. I've updated the patch to use substituteAll.
