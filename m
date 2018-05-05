From: "tiramiseb" <tiramiseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libGL.so missing in the mesa-drivers package
Date: Sat, 05 May 2018 09:24:58 +0000
Message-ID: <40001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40001
X-GitHub-Login: tiramiseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After upgrading from 18.03 to unstable, curabydagoma (whose package I maintain) does not work anymore, with error "Unable to load OpenGL library". I have easily narrowed it down to the pyopengl package.

But I don't know what I can do to fix this error...

### Steps to reproduce
```
$ nix-shell -p pythonPackages.pyopengl --run 'python -c "from OpenGL.GLU import *"'
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/rvpx3bywp7frx906whk288c8m7g41pdv-python2.7-pyopengl-3.1.0/lib/python2.7/site-packages/OpenGL/GLU/__init__.py", line 2, in <module>
    from OpenGL import platform
  File "/nix/store/rvpx3bywp7frx906whk288c8m7g41pdv-python2.7-pyopengl-3.1.0/lib/python2.7/site-packages/OpenGL/platform/__init__.py", line 35, in <module>
    _load()
  File "/nix/store/rvpx3bywp7frx906whk288c8m7g41pdv-python2.7-pyopengl-3.1.0/lib/python2.7/site-packages/OpenGL/platform/__init__.py", line 32, in _load
    plugin.install(globals())
  File "/nix/store/rvpx3bywp7frx906whk288c8m7g41pdv-python2.7-pyopengl-3.1.0/lib/python2.7/site-packages/OpenGL/platform/baseplatform.py", line 92, in install
    namespace[ name ] = getattr(self,name,None)
  File "/nix/store/rvpx3bywp7frx906whk288c8m7g41pdv-python2.7-pyopengl-3.1.0/lib/python2.7/site-packages/OpenGL/platform/baseplatform.py", line 14, in __get__
    value = self.fget( obj )
  File "/nix/store/rvpx3bywp7frx906whk288c8m7g41pdv-python2.7-pyopengl-3.1.0/lib/python2.7/site-packages/OpenGL/platform/glx.py", line 96, in GetCurrentContext
    return self.GL.glXGetCurrentContext
  File "/nix/store/rvpx3bywp7frx906whk288c8m7g41pdv-python2.7-pyopengl-3.1.0/lib/python2.7/site-packages/OpenGL/platform/baseplatform.py", line 14, in __get__
    value = self.fget( obj )
  File "/nix/store/rvpx3bywp7frx906whk288c8m7g41pdv-python2.7-pyopengl-3.1.0/lib/python2.7/site-packages/OpenGL/platform/glx.py", line 20, in GL
    raise ImportError("Unable to load OpenGL library", *err.args)
ImportError: ('Unable to load OpenGL library', 'libGL.so: cannot open shared object file: No such file or directory', 'libGL.so', 'libGL.so')
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.38, NixOS, 18.09.git.af55a0c (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-17.09.3047.8bce347f02f"`
 - nixpkgs: `/home/sebastien/Code/nixpkgs-channels` (this is a copy of the nixos-unstable branch of nixpkgs-channels).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40001
