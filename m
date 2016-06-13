From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TexLive: xindy is not available
Date: Mon, 13 Jun 2016 11:52:19 +0000
Message-ID: <16207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16207
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `xindy` command is not available.

@vcunat any idea what's missing?
### Steps to reproduce

Install `xindy` or `collection-binextra`, e.g.:

```
    (texlive.combine {
     inherit (texlive) scheme-basic collection-bibtexextra collection-binextra
     collection-fontsrecommended collection-genericextra
     collection-genericrecommended collection-langgreek collection-latex
     collection-latexextra collection-latexrecommended collection-metapost
     collection-publishers collection-science collection-xetex xindy;
    })
```

```
 % xindy
zsh: command not found: xindy
```
## Technical details
- System: NixOS 16.09.git.c3d5a0a (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09.git.c3d5a0a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16207
