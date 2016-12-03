From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gopenvpn: init at 0.8
Date: Sat, 03 Dec 2016 11:43:11 +0000
Message-ID: <20859.rc90755786@nixpkgs.nixlore.dev>
In-Reply-To: <20859.patch.74016fad53b4@nixpkgs.nixlore.dev>
References: <20859@nixpkgs.nixlore.dev> <20859.patch.74016fad53b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20859#discussion_r90755786
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-2/desktop/gopenvpn/default.nix b/pkgs/desktops/gnome-2/desktop/gopenvpn/default.nix
> @@ -20,12 +18,23 @@ in stdenv.mkDerivation rec {
> [...]
>    patchPhase = ''
>      # configure and remote extra "po/Makefile.in" in AC_CONFIG_FILES
>      sed -i -e 's:AC_CONFIG_FILES(\[pixmaps/Makefile po/Makefile.in:AC_CONFIG_FILES(\[pixmaps/Makefile:g' configure.ac
>      cat configure.ac | grep CONFIG_FILES
>    '';
>  
> +  # configure with pkexec to be able to run openvpn as privileged user
> +  configureFlags = ["--with-pkexec=${pkexecPath}/bin/pkexec"];

I mixed `pkexecPath` up with a package variable. 
It should be:

```
configureFlags = ["--with-pkexec=${pkexecPath}/bin/pkexec"];
```

instead.
