From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] qtikz: unstable-20161122 -> 0.12
Date: Wed, 05 Jun 2019 16:27:19 +0000
Message-ID: <62733.rc290827090@nixpkgs.nixlore.dev>
In-Reply-To: <62733.patch.3277a77ebb86@nixpkgs.nixlore.dev>
References: <62733@nixpkgs.nixlore.dev> <62733.patch.3277a77ebb86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62733#discussion_r290827090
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

```suggestion
    TIKZ_DOCUMENTATION_DEFAULT = ${pgf}/share/texmf-nix/doc/generic/pgf/pgfmanual.pdf
```
