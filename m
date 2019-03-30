From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Provide a texlive collection with everything needed by sphinx
Date: Sat, 30 Mar 2019 09:13:49 +0000
Message-ID: <58571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58571
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I a trying to use nixpkgs to build sphinx documentation, including pdf output, and I am currently writing an expression
```
      tex = pkgs.texlive.combine {
        inherit (pkgs.texlive) scheme-basic latexmk cmap collection-fontsrecommended fncychap titlesec tabulary;
      };
```
by trial and error, adding one package at a time.

This is a bit silly, and I feel that if I call `sphinx latexpdf`, then I should not be concerned with the internal dependencies of sphinx, which are an implementation detail. Also, as sphinx evolve, this will break.

It would be nice therefore if there was a ready-made derivation or texlive package set for “all things needed by sphinx”.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58571
