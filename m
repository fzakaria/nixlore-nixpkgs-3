From: "ngn999" <ngn999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive add custom .sty file
Date: Mon, 10 Mar 2025 08:39:42 +0000
Message-ID: <11893.c2709806918@nixpkgs.nixlore.dev>
In-Reply-To: <11893@nixpkgs.nixlore.dev>
References: <11893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11893#issuecomment-2709806918
X-GitHub-Login: ngn999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After providing the latest [document](https://github.com/NixOS/nixpkgs/blob/nixpkgs-unstable/doc/languages-frameworks/texlive.section.md), the LLM generated a working solution:
```nix
{
  description = "LaTeX Document Demo";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };
  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    with flake-utils.lib;
    eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};

        # Create a custom pgf-go package
        pgfGoPkg = pkgs.stdenvNoCC.mkDerivation {
          pname = "pgf-go";
          version = "0.2025.03.07";

          # Use multiple outputs as expected by texlive.combine
          outputs = [
            "out"
            "tex"
            "texdoc"
          ];

          # Add texlive dependencies (pgf is required by pgf-go)
          passthru.tlDeps = with pkgs.texlive; [ pgf ];

          src = pkgs.fetchzip {
            url = "https://mirrors.ctan.org/graphics/pgf/contrib/pgf-go.zip";
            sha256 = "sha256-q52jF5HHXJY/F0K/eIfOaiPd3Xnfj1R0B/WnsHGuBWY="; # Replace if this doesn't work
            stripRoot = false;
          };

          dontConfigure = true;
          dontBuild = true;

          installPhase = ''
            runHook preInstall

            # Install runtime files in the "tex" output according to TDS
            mkdir -p $tex/tex/latex/pgf-go
            cp -r pgf-go/latex/*.sty $tex/tex/latex/pgf-go/

            # Install documentation in the "texdoc" output
            mkdir -p $texdoc/doc/latex/pgf-go
            cp -r pgf-go/doc/* $texdoc/doc/latex/pgf-go/
            cp pgf-go/*.pdf $texdoc/doc/latex/pgf-go/

            # We need at least an empty out directory
            mkdir -p $out

            runHook postInstall
          '';

          meta = {
            description = "Drawing Go positions and diagrams with PGF/TikZ";
            license = pkgs.lib.licenses.gpl2;
            platforms = pkgs.lib.platforms.all;
          };
        };

        tex = pkgs.texlive.combine {
          inherit (pkgs.texlive)
            scheme-small
            scheme-context
            context-simpleslides
            latex-bin
            latexmk
            nicematrix
            coffeestains
            luatexja
            pxrubrica
            titlesec
            colortbl
            emoji
            haranoaji
            haranoaji-extra
            luacode
            go
            ;
          # Add the custom pgf-go package
          pgf-go = pgfGoPkg;
        };
      in
      rec {
        packages = {
          document = pkgs.stdenvNoCC.mkDerivation rec {
            name = "latex-demo-document";
            src = self;
            buildInputs = [
              pkgs.coreutils
              tex
            ];
            phases = [
              "unpackPhase"
              "buildPhase"
              "installPhase"
            ];
            buildPhase = ''
              export PATH="${pkgs.lib.makeBinPath buildInputs}";
              export HOME=''$(mktemp -d);
              luaotfload-tool --cache=erase --flush-lookups --force --update;
              mkdir -p .cache/texmf-var;
              latexmk -interaction=nonstopmode -pdf -lualatex \
                japanese.tex
            '';
            installPhase = ''
              mkdir -p $out
              cp japanese.pdf $out/
            '';
          };
        };
        defaultPackage = packages.document;
      }
    );
}
```
