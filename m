From: "mredaelli" <mredaelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ifxetex.sty problem
Date: Tue, 27 Nov 2018 20:19:43 +0000
Message-ID: <51141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51141
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The LaTeX package `ifxetex` seems not to be working anymore.

It used to earlier, but I'm not sure how earlier.

### Steps to reproduce

With this `default.nix`
```nix
with import <nixpkgs> { }; 
let mytex = texlive.combine {
  inherit (texlive) scheme-small collection-latexrecommended titlesec multirow ifxetex;
};
in
stdenv.mkDerivation {
  name = "my-environment";
  buildInputs = [
    mytex
  ];
}
```
Compiling this document
```tex
\documentclass[a4paper,10pt]{memoir} 
\begin{document}
ciao
\end{document}
```
gives
```
(/nix/store/aka9azzlv7cdczxlqwpjnnynhbfivn74-texlive-combined-2018/share/texmf/
tex/generic/oberdiek/ifpdf.sty)

! LaTeX Error: File `ifetex.sty' not found.
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.79, NixOS, 18.09.1363.b37872d4268 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1363.b37872d4268, nixos-unstable-18.09pre143771.a8c71037e04"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51141
