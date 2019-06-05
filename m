From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qtikz: unstable-20161122 -> 0.12
Date: Wed, 05 Jun 2019 21:27:54 +0000
Message-ID: <62733.rc290942491@nixpkgs.nixlore.dev>
In-Reply-To: <62733.rc290827090@nixpkgs.nixlore.dev>
References: <62733@nixpkgs.nixlore.dev> <62733.rc290827090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62733#discussion_r290942491
X-GitHub-Login: layus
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

Well, then the value for TIKZ_DOCUMENTATION_DEFAULT (`"/usr/share/doc/texmf/pgf/pgfmanual.pdf.gz"`) from that file will also take precedence over anything we could set from qmakeflags, right ?
