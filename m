From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bleachbit: 2.0 -> 2.2
Date: Sat, 23 Mar 2019 02:09:25 +0000
Message-ID: <58152.rc268378058@nixpkgs.nixlore.dev>
In-Reply-To: <58152.patch.5be54d01c867@nixpkgs.nixlore.dev>
References: <58152@nixpkgs.nixlore.dev> <58152.patch.5be54d01c867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58152#discussion_r268378058
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bleachbit/default.nix b/pkgs/applications/misc/bleachbit/default.nix
> @@ -1,25 +1,26 @@
> [...]
>  
>    postInstall = ''
> -    mkdir -p $out/bin
> -    cp bleachbit.py $out/bin/bleachbit
> -    chmod +x $out/bin/bleachbit
> -
> -    substituteInPlace $out/bin/bleachbit --replace "#!/usr/bin/env python" "#!${pythonPackages.python.interpreter}"
> +    make install SHELL=${stdenv.shell} prefix=${placeholder "out"}

Can't you drop this entirely and just use `makeFlags`?
