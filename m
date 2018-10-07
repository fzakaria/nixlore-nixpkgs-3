From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: emacs: evil-collection not working
Date: Sun, 07 Oct 2018 08:40:40 +0000
Message-ID: <47993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47993
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

So, a bit of background: evil-collection wants a variable `evil-wants-integration` set to nil before evil (not evil-collection!) is loaded via `(require 'evil)`. However, even if my emacs init file is empty except:

```
(setq evil-wants-integration nil)
(require 'evil)
(require 'evil-collection)
```

still, a message pops up warning me that `evil-wants-integration` was set to nil, but not before initializing evil. Is this an artifact of the way emacs is packaged in nixpkgs? I'm using `(emacsPackagesNgGen emacs).emacsWithPackages (epkgs: [ ...]))` to construct my emacs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47993
