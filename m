From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.bcc: make it useable as a python library
Date: Sun, 13 May 2018 09:55:22 +0000
Message-ID: <40426.rc187794976@nixpkgs.nixlore.dev>
In-Reply-To: <40426.patch.c52dff6d8413@nixpkgs.nixlore.dev>
References: <40426@nixpkgs.nixlore.dev> <40426.patch.c52dff6d8413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40426#discussion_r187794976
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bcc/default.nix b/pkgs/os-specific/linux/bcc/default.nix
> @@ -47,14 +58,15 @@ stdenv.mkDerivation rec {
> [...]
> -        --prefix LD_LIBRARY_PATH : $out/lib \
> -        --prefix PYTHONPATH : "$pythonLibs"
> +      ln -s $f $out/bin/$(basename $f)
>      done
>    '';
>  
> +  postFixup = ''
> +    wrapPythonProgramsIn "$out/share/bcc/tools" "$out $pythonPath"

deadlock-detector is still broken because of this: https://github.com/NixOS/nixpkgs/issues/40427
