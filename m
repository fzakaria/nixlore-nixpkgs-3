From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qtikz: unstable-20161122 -> 0.12
Date: Wed, 05 Jun 2019 21:54:38 +0000
Message-ID: <62733.rc290950987@nixpkgs.nixlore.dev>
In-Reply-To: <62733.rc290827090@nixpkgs.nixlore.dev>
References: <62733@nixpkgs.nixlore.dev> <62733.rc290827090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62733#discussion_r290950987
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ktikz/default.nix b/pkgs/applications/graphics/ktikz/default.nix
> @@ -46,24 +53,22 @@ stdenv.mkDerivation rec {
>      # lrelease command:
>      LRELEASECOMMAND = lrelease
>      # qcollectiongenerator command:
> -    #QCOLLECTIONGENERATORCOMMAND = qcollectiongenerator
> +    QCOLLECTIONGENERATORCOMMAND = qhelpgenerator
>  
>      # TikZ documentation default file path:
>      TIKZ_DOCUMENTATION_DEFAULT = @out@/share/doc/texmf/pgf/pgfmanual.pdf.gz

I would just patch it in the file with `substituteAll` now and report upstream the need to be able to set it as `qmake` argument:

https://github.com/NixOS/nixpkgs/blob/c68b82c7795b942415ac5bdfc5e485ee71bf8b70/pkgs/development/libraries/qt-5/hooks/qmake-hook.sh#L4-L11

Also we apparently already set `PREFIX`.
