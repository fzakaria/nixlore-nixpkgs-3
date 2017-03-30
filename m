From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive: xelatex doesn't see fonts
Date: Thu, 30 Mar 2017 20:47:28 +0000
Message-ID: <24485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24485
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On Darwin, texlive does not system or nixpkgs installed fonts.

### Steps to reproduce

```test.tex
\documentclass{minimal}
\usepackage{fontspec}
\setmainfont{Latin Modern Sans}
\begin{document}
Hello
\end{document}
```

```bash
$ nix-shell --pure -p "(texlive.combine { inherit (texlive) scheme-basic xetex xetex-def lm fontspec euenc; })" lmodern which --command 'xelatex fontspec-test.tex'
```

## Technical details

* System: OSX 10.12.4
* Nix version: 1.11.6
* Nixpkgs version: 17.09pre104446.09c91f5

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24485
