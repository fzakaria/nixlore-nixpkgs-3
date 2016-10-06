From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ConTeXt can't find mtx-context.lua unless TEXMF is manually set
Date: Thu, 06 Oct 2016 01:39:53 +0000
Message-ID: <19279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19279
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``` bash
[anders@gurney:~/playground]
$ git clone git@github.com:mszep/pandoc_resume
Cloning into 'pandoc_resume'...
remote: Counting objects: 153, done.        
remote: Total 153 (delta 0), reused 0 (delta 0), pack-reused 153        
Receiving objects: 100% (153/153), 58.20 KiB | 0 bytes/s, done.
Resolving deltas: 100% (64/64), done.
[anders@gurney:~/playground]
$ nix-shell -p haskellPackages.pandoc -p 'texlive.combine { inherit (texlive) scheme-context; }'

[nix-shell:~/playground]$ cd pandoc_resume/

[nix-shell:~/playground/pandoc_resume]$ make pdf
pandoc --standalone --template style_chmduquesne.tex \
--from markdown --to context \
-V papersize=A4 \
-o resume.tex resume.md; \
context resume.tex

mtxrun          | unknown script 'context.lua' or 'mtx-context.lua'
make: *** [Makefile:5: resume.pdf] Error 1

[nix-shell:~/playground/pandoc_resume]$ nativeBuildInputsAsBashArray=($nativeBuildInputs)

[nix-shell:~/playground/pandoc_resume]$ TEXMF=${nativeBuildInputsAsBashArray[1]}/share/texmf make pdf
# output elided, but it works just fine
```

I shouldn't have to set TEXMF myself

I'm on current NixOS unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19279
