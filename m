From: "Hodapp87" <Hodapp87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: R's Sweave.sty not accessible to texlive
Date: Tue, 17 Jan 2017 16:25:18 +0000
Message-ID: <21952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21952
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The R package in nixpkgs produces the directory `lib/R/share/texmf/tex/latex/` which has files like `Sweave.sty`. These files (to my knowledge) serve only to allow LaTeX to use the `.tex` files which Sweave produces - but texlive can't exactly find them.

I would solve this myself but I don't yet know Nix well enough. If anyone could point to any packages that solve a similar problem, that would help.

### Steps to reproduce

Install `R` and `texlive.combined.scheme-full` (other texlive packages may work similarly). Save the below as `example.Rnw`:
```latex
\documentclass{article}
\begin{document}
<<>>=
print("foo")
@ 
\end{document}
```
Then run:

    R CMD Sweave example.Rnw
    latex example.tex

latex will halt with:

    ! LaTeX Error: File `Sweave.sty' not found.

This has a somewhat kludgey workaround in the form of instead running something like:

    TEXINPUTS=".:/nix/store/i8cbhc7q0l1lkq3ynzxx0q5dh4s3dmd1-R-3.2.3/lib/R/share/texmf/tex/latex:" latex example.tex

## Technical details

* System: 16.09.1324.1dd0fb6 (Flounder)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "16.09.1324.1dd0fb6"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21952
