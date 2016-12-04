From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pandoc + LaTeX? Compose/sequence derivations?
Date: Sun, 04 Dec 2016 08:18:09 +0000
Message-ID: <20887.c264690685@nixpkgs.nixlore.dev>
In-Reply-To: <20887@nixpkgs.nixlore.dev>
References: <20887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20887#issuecomment-264690685
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure. Any particular reason you don't want to use pandoc to go to pdf via latex?

Here's an example of how to use runCommand to convert from markdown to latex with pandoc.
```nix
with import <nixpkgs> {};
let
  markdown_to_latex = filename: let
    name = lib.nameFromURL (builtins.toString filename) ".";
  in pkgs.runCommand  "${name}.tex" {
    buildInputs = [ pkgs.pandoc ];
  } ''
    pandoc ${filename} -o $out
  '';
in markdown_to_latex ./example.md
```
