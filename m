From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] deepin: update packages
Date: Sat, 04 May 2019 17:22:31 +0000
Message-ID: <60926.rc280989022@nixpkgs.nixlore.dev>
In-Reply-To: <60926.patch.0c82c7b41bde@nixpkgs.nixlore.dev>
References: <60926@nixpkgs.nixlore.dev> <60926.patch.0c82c7b41bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60926#discussion_r280989022
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/dtkcore/default.nix b/pkgs/desktops/deepin/dtkcore/default.nix
> @@ -3,41 +3,39 @@
> [...]
> -    qmakeFlags="$qmakeFlags QT_HOST_DATA=$out"
> -  '';
> +  qmakeFlags = [ "MKSPECS_INSTALL_DIR=${placeholder "out"}/mkspecs" ];
>  
>    postFixup = ''
>      chmod +x $out/lib/dtk2/*.py
>      wrapPythonProgramsIn "$out/lib/dtk2" "$out $pythonPath"
> +    searchHardCodedPaths $out  # debugging

ditto
