From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pysaml depends on pythonFull?
Date: Tue, 04 Oct 2016 15:11:24 +0000
Message-ID: <19225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19225
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`pysaml2` depends on `dbm`, which is a core package of python that's only available on `pythonFull`.
### Steps to reproduce

Run:
```
nix-shell -p "(import ./. {}).python" -p "(import ./. {}).pythonPackages.pysaml2"
```
In the shell, import `saml2.server`, and it'll tell you
```
>>> import saml2.server
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/3rn4v9cqh5yi6askkcdjq4wipmswxjr9-python2.7-pysaml2-3.0.2/lib/python2.7/site-packages/saml2/server.py", line 12, in <module>
    import dbm
ImportError: No module named dbm
```
If instead you use:
```
nix-shell -p "(import ./. {}).pythonFull" -p "(import ./. {}).pythonPackages.pysaml2"
```
Everything works fine.
## Technical details
- Nix version: nix-env (Nix) 1.10
- Nixpkgs version: e70a2badc2f956ecfb975484e2dc3037a2e24573

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19225
