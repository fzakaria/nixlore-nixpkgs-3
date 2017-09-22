From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: collision between texlive and asymptote
Date: Fri, 22 Sep 2017 16:22:38 +0000
Message-ID: <29671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29671
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Having both              `asymptote` and       `texlive.combined.scheme-full` in my `nixpkgs/config.nix` triggers the following error on `nix-env -i all`:

```
collision between `/nix/store/jl8fkpzhf1p21mi8yhj08d01d8jf5yz5-texlive-combined-full-2016/share/texmf/tex/latex/asymptote/asymptote.sty' and `/nix/store/1dqwslmjb75n2x3niqs0ajim09ydzwkz-asymptote-2.39/share/texmf/tex/latex/asymptote/asymptote.sty'
```

TeXLive itself doesn't provide asymptote: there's no `asy` binary in path.

### Steps to reproduce

Try to install `asymptote` and       `texlive.combined.scheme-full` together.  

This seems to also be the case with the `medium` texlive scheme. I haven't tried with others.

## Technical details

* System: NixOS 17.03.1825.df7e518568 (Gorilla)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: "17.03.1825.df7e518568"
* Sandboxing enabled: no

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29671
