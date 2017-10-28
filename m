From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python2nix: old/wrong/missing dependency?
Date: Sat, 28 Oct 2017 10:35:19 +0000
Message-ID: <30887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30887
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

python2nix doesn't work on stable-17.09.
```
> python2nix
Traceback (most recent call last):
  File "/nix/store/z313xd7cpglh486jd08ckxgsjrgifijm-python2nix-20140927/bin/.python2nix-wrapped", line 8, in <module>
    from python2nix import main
  File "/nix/store/z313xd7cpglh486jd08ckxgsjrgifijm-python2nix-20140927/lib/python2.7/site-packages/python2nix/__init__.py", line 5, in <module>
    from python2nix import pip_deps
  File "/nix/store/z313xd7cpglh486jd08ckxgsjrgifijm-python2nix-20140927/lib/python2.7/site-packages/python2nix/pip_deps.py", line 15, in <module>
    from pip.log import logger
ImportError: No module named log
```
### Steps to reproduce

Run
```
> nix-env -i python2nix
> python2nix
```
## Technical details

* System: 17.09.1880.ac2bb5684c (Hummingbird)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 17.09.1880.ac2bb5684c
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30887
