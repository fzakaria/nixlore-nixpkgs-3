From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [wip] pythonPackages.bcc-python: init at 0.5
Date: Tue, 29 May 2018 10:08:36 +0000
Message-ID: <41196.rc191370447@nixpkgs.nixlore.dev>
In-Reply-To: <41196.patch.e1d1d4ad9b6b@nixpkgs.nixlore.dev>
References: <41196@nixpkgs.nixlore.dev> <41196.patch.e1d1d4ad9b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41196#discussion_r191370447
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bcc/default.nix b/pkgs/os-specific/linux/bcc/default.nix
> @@ -47,13 +58,17 @@ stdenv.mkDerivation rec {
> [...]
>        makeWrapper $f $out/bin/$(basename $f) \
>          --prefix LD_LIBRARY_PATH : $out/lib \
>          --prefix PYTHONPATH : "$pythonLibs"
>      done
> -  '';
> +  ''
> +  + lib.optionalString pythonSupport ''
> +    moveToOutput lib/python2.7 "$py"

`${python.libPrefix}` ?
