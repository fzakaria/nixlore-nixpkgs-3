From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qtikz: unstable-20161122 -> 0.12
Date: Wed, 05 Jun 2019 16:16:24 +0000
Message-ID: <62733.rc290822734@nixpkgs.nixlore.dev>
In-Reply-To: <62733.patch.3277a77ebb86@nixpkgs.nixlore.dev>
References: <62733@nixpkgs.nixlore.dev> <62733.patch.3277a77ebb86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62733#discussion_r290822734
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ktikz/default.nix b/pkgs/applications/graphics/ktikz/default.nix
> @@ -46,24 +53,22 @@ stdenv.mkDerivation rec {
> [...]
>      TIKZ_DOCUMENTATION_DEFAULT = @out@/share/doc/texmf/pgf/pgfmanual.pdf.gz
>    '';
>  
>    # 1. Configuration is done by overwriting qtikzconfig.pri
> -  # 2. Recent Qt removed QString::fromAscii in favor of QString::fromLatin1
> -  patchPhase = ''
> +  postPatch = ''
>      echo "$conf" | sed "s!@out@!$out!g" > qmake/qtikzconfig.pri

Can you use `${placeholder "out"}` in the `conf` instead of `sed`ing?
