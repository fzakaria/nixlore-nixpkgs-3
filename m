From: "awjamison" <awjamison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser segfaults under Qt 5.5
Date: Sun, 17 Jul 2016 23:07:34 +0000
Message-ID: <17052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17052
X-GitHub-Login: awjamison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On unstable, qutebrowser 0.7 is built with Qt 5.5.1 and PyQt 5.5.1. There is a known issue in this version of Qt where non-scalable fonts result in a segfault (https://bugreports.qt.io/browse/QTBUG-45963). Loading a webpage that uses these fonts causes the browser to crash. 

The fix is to build against a newer version of Qt, e.g. 5.6. I'm unsure whether PyQt also needs to be bumped. PyQt is currently at 5.5.1 and will need to be updated if that is the case.
### Steps to reproduce

Install qutebrowser
Go to github.com
## Technical details
- System: NixOS 16.09pre85931.125ffff (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre85931.125ffff

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17052
