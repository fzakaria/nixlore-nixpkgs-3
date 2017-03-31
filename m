From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build python36Packages.pycairo
Date: Fri, 31 Mar 2017 08:35:10 +0000
Message-ID: <24501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24501
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to build `pycairo` fails with `AttributeError: Can't pickle local object 'Context.__init__.<locals>.node_class'`. This is a known issue as indicated [here](https://bugs.freedesktop.org/show_bug.cgi?id=76759) and [here](https://svnweb.freebsd.org/ports/head/graphics/py3-cairo/files/pycairo-1.10.0-waf-py3_5.patch?revision=401900&view=markup).

### Steps to reproduce

`nix-shell -p python36Packages.pycairo`

## Technical details

* System: 17.09pre104652.08c87ee (Hummingbird)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.09pre104652.08c87ee"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24501
