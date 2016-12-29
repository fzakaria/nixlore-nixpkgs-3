From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: calibre fails to run (html5lib related)
Date: Thu, 29 Dec 2016 20:39:29 +0000
Message-ID: <21504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21504
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When attempting to run a version of calibre built some time after the 20th, you get the following backtrace:
```
mdorman@aching:~$ calibre
Traceback (most recent call last):
  File "/nix/store/cywfl37grsx3jrgz4igalf29xprr2q0y-calibre-2.75.1/lib/calibre/calibre/gui2/ui.py", line 233, in initialize
    ac.do_genesis()
  File "/nix/store/cywfl37grsx3jrgz4igalf29xprr2q0y-calibre-2.75.1/lib/calibre/calibre/gui2/actions/__init__.py", line 145, in do_genesis
    self.genesis()
  File "/nix/store/cywfl37grsx3jrgz4igalf29xprr2q0y-calibre-2.75.1/lib/calibre/calibre/gui2/actions/add.py", line 83, in genesis
    from calibre.ebooks.oeb.polish.create import valid_empty_formats
  File "/nix/store/cywfl37grsx3jrgz4igalf29xprr2q0y-calibre-2.75.1/lib/calibre/calibre/ebooks/oeb/polish/create.py", line 18, in <module>
    from calibre.ebooks.oeb.polish.parsing import parse
  File "/nix/store/cywfl37grsx3jrgz4igalf29xprr2q0y-calibre-2.75.1/lib/calibre/calibre/ebooks/oeb/polish/parsing.py", line 16, in <module>
    from html5lib.treebuilders._base import TreeBuilder as BaseTreeBuilder
ImportError: No module named _base
```
### Steps to reproduce

Run the executable.

## Technical details

* System: NixOS 17.03.git.28ea063
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "17.03.git.28ea063018"

Based strictly on the fact that it's something named 'html5lib' complaining, I'm pulling @phanimahesh in, since he updated that python lib 7 days ago.  I'll try to isolate the failure further.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21504
