From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pandoc + LaTeX? Compose/sequence derivations?
Date: Sun, 04 Dec 2016 22:22:14 +0000
Message-ID: <20887.c264736332@nixpkgs.nixlore.dev>
In-Reply-To: <20887@nixpkgs.nixlore.dev>
References: <20887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20887#issuecomment-264736332
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sid-kap
```nix
with import <nixpkgs> {};
let
  markdown_to_pdf = filename: let
    name = lib.nameFromURL (builtins.toString filename) ".";
  in pkgs.runCommand  "${name}.pdf" {
    buildInputs = [ pandoc texlive.combined.scheme-small ];
  } ''
    pandoc ${filename} -o $out
  '';
in markdown_to_pdf ./example.md
```
