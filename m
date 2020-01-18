From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyopengl: `from OpenGL import GL` throws error after version bump to 3.1.4
Date: Sat, 18 Jan 2020 08:58:55 +0000
Message-ID: <76822.c575880290@nixpkgs.nixlore.dev>
In-Reply-To: <76822@nixpkgs.nixlore.dev>
References: <76822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76822#issuecomment-575880290
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same with python2:
```
Python 2.7.17 (default, Oct 19 2019, 18:58:51) 
[GCC 9.2.0] on linux2
Type "help", "copyright", "credits" or "license" for more information.
>>> from OpenGL import GL
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/c0kn3cb123s25g5g0k71398iz5jcd816-python-2.7.17-env/lib/python2.7/site-packages/OpenGL/GL/__init__.py", line 4, in <module>
    from OpenGL.GL.VERSION.GL_1_1 import *
  File "/nix/store/c0kn3cb123s25g5g0k71398iz5jcd816-python-2.7.17-env/lib/python2.7/site-packages/OpenGL/GL/VERSION/GL_1_1.py", line 14, in <module>
    from OpenGL.raw.GL.VERSION.GL_1_1 import *
  File "/nix/store/c0kn3cb123s25g5g0k71398iz5jcd816-python-2.7.17-env/lib/python2.7/site-packages/OpenGL/raw/GL/VERSION/GL_1_1.py", line 7, in <module>
    from OpenGL.raw.GL import _errors
  File "/nix/store/c0kn3cb123s25g5g0k71398iz5jcd816-python-2.7.17-env/lib/python2.7/site-packages/OpenGL/raw/GL/_errors.py", line 4, in <module>
    _error_checker = _ErrorChecker( _p, _p.GL.glGetError )
AttributeError: 'NoneType' object has no attribute 'glGetError'
```
