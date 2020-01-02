From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyopengl: `from OpenGL import GL` throws error after version bump to 3.1.4
Date: Thu, 02 Jan 2020 13:15:18 +0000
Message-ID: <76822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76822
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`from OpenGL import GL` works in pyopengl 3.1.0, and doesn't with pyopengl 3.1.4.

**To Reproduce**
Contents of `shell.nix`, in nixpkgs root (tested with commit 53553286b65db0ffe192fe46417919e396a167ba):
```nix
with import ./default.nix {};
mkShell { buildInputs = [ (python3.withPackages (pp: with pp; [pyopengl])) ];
```
```
$ nix-shell
[nix-shell]$ python3
>>> from OpenGL import GL
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/0jhwxaynxvz7alnwb2pib4980k55q3l4-python3-3.7.5-env/lib/python3.7/site-packages/OpenGL/GL/__init__.py", line 4, in <module>
    from OpenGL.GL.VERSION.GL_1_1 import *
  File "/nix/store/0jhwxaynxvz7alnwb2pib4980k55q3l4-python3-3.7.5-env/lib/python3.7/site-packages/OpenGL/GL/VERSION/GL_1_1.py", line 14, in <module>
    from OpenGL.raw.GL.VERSION.GL_1_1 import *
  File "/nix/store/0jhwxaynxvz7alnwb2pib4980k55q3l4-python3-3.7.5-env/lib/python3.7/site-packages/OpenGL/raw/GL/VERSION/GL_1_1.py", line 7, in <module>
    from OpenGL.raw.GL import _errors
  File "/nix/store/0jhwxaynxvz7alnwb2pib4980k55q3l4-python3-3.7.5-env/lib/python3.7/site-packages/OpenGL/raw/GL/_errors.py", line 4, in <module>
    _error_checker = _ErrorChecker( _p, _p.GL.glGetError )
AttributeError: 'NoneType' object has no attribute 'glGetError'
```
**Expected behavior**
There should be no error on importing `OpenGL.GL`.

**Additional context**
This breaks `friture`, and maybe other packages - although I didn't find packages in nixpkgs that use `python3Packages.pyopengl`.

Maintainer information:
```yaml
attribute: pyopengl
```
@FRidh

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76822
