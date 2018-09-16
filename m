From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gtk-doc: don't build with dblatex by default
Date: Sun, 16 Sep 2018 23:41:02 +0000
Message-ID: <46761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46761
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix #46740 . Make it optional: (`withDblatex ? false`) to remove the dependency of `gtk-doc` on texlive.
Without `dblatex`, it cannot generate pdf docs, but most people wouldn't want those by default anyway.

Now changes to `texlive` don't trigger mass rebuilds any more. 
This may also help with https://github.com/NixOS/nixpkgs/pull/45950#issuecomment-421545698.

###### Things done

- [x] built in sandbox on NixOS 

---

cc @jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46761
base-commit: 72cfa07dd3cb7120d07cbd751a201b116b0efcb2
