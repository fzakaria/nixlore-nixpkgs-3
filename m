From: "robertodr" <robertodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TeXLive package collections not found
Date: Sat, 07 Apr 2018 16:40:42 +0000
Message-ID: <38559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38559
X-GitHub-Login: robertodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Under 17.09 I had this in my `configuration.nix` to install TeXLive:
```
(texlive.combine {
   inherit (texlive)
   collection-basic
   collection-bibtexextra
   collection-binextra
   collection-fontsextra
   collection-fontsrecommended
   collection-fontutils
   collection-formatsextra
   collection-genericextra
   collection-genericrecommended
   collection-langenglish
   collection-langeuropean
   collection-langitalian
   collection-latex
   collection-latexextra
   collection-latexrecommended
   collection-luatex
   collection-mathextra
   collection-metapost
   collection-pictures
   collection-plainextra
   collection-pstricks
   collection-publishers
   collection-science
   collection-xetex;
})
```
The following seem not to be available anymore:
- `collection-genericextra`
- `collection-genericrecommended`
- `collection-mathextra`
- `collection-plainextra`
- `collection-science`

though I can see that they are defined in [here](https://github.com/NixOS/nixpkgs/blob/18.03/pkgs/tools/typesetting/tex/texlive/pkgs.nix)
Am I doing something wrong?

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03.131807.489a14add9a (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(roberto): `""`
 - channels(root): `"nixos-18.03, nixos-unstable-18.09pre133640.ea145b68a01"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38559
