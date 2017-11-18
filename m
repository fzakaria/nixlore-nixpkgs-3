From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anki fails to start with No module named BeautifulSoup
Date: Sat, 18 Nov 2017 08:08:49 +0000
Message-ID: <31786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31786
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Wanted to try anki so I installed it but on launch anki triggers
```

Traceback (most recent call last):
  File "/nix/store/lw7z3zdwcz57x3p7485vv3kvvn608mrc-anki-2.0.47/bin/.anki-wrapped", line 3, in <module>
    import aqt
  File "/nix/store/lw7z3zdwcz57x3p7485vv3kvvn608mrc-anki-2.0.47/lib/python2.7/site-packages/aqt/__init__.py", line 79, in <module>
    dialogs = DialogManager()
  File "/nix/store/lw7z3zdwcz57x3p7485vv3kvvn608mrc-anki-2.0.47/lib/python2.7/site-packages/aqt/__init__.py", line 46, in __init__
    from aqt import addcards, browser, editcurrent
  File "/nix/store/lw7z3zdwcz57x3p7485vv3kvvn608mrc-anki-2.0.47/lib/python2.7/site-packages/aqt/addcards.py", line 13, in <module>
    import aqt.editor, aqt.modelchooser, aqt.deckchooser
  File "/nix/store/lw7z3zdwcz57x3p7485vv3kvvn608mrc-anki-2.0.47/lib/python2.7/site-packages/aqt/editor.py", line 21, in <module>
    from BeautifulSoup import BeautifulSoup
ImportError: No module named BeautifulSoup

```
beautfiulsoup is packaged but I suspect it' due to python oddities
@the-kenny

### Steps to reproduce

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.12, NixOS, 18.03.git.203c952 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.1502.19879836d1"`
 - channels(teto): `"nixos-18.03pre120249.9ea242c617"`
 - nixpkgs: `/home/teto/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31786
