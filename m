From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building mesa 12.0
Date: Tue, 02 Aug 2016 00:21:19 +0000
Message-ID: <17442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17442
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm [trying](https://github.com/rnhmjoj/nixpkgs/blob/mesa/pkgs/development/libraries/mesa/default.nix) to upgrade the mesa package to 12.0.1, with no success so far.
The library now requires `mako` (a python template engine) to generate code
Without it the build fails with the error:
```
Making all in mesa
make[3]: Entering directory '/tmp/nix-build-mesa-noglu-12.0.1.drv-0/mesa-12.0.1/src/mesa'
  GEN      main/format_info.h
  GEN      main/format_pack.c
Traceback (most recent call last):
  File "./main/format_pack.py", line 3, in <module>
    from mako.template import Template
ImportError: No module named mako.template
```
However adding `pythonPackages.Mako` to the build inputs doesn't work either: it fails with the same error but in a different module:
```
  GEN      brw_nir_trig_workarounds.c
Traceback (most recent call last):
  File "./brw_nir_trig_workarounds.py", line 24, in <module>
    import nir_algebraic
  File "/tmp/nix-build-mesa-noglu-12.0.1.drv-0/mesa-12.0.1/src/compiler/nir/nir_algebraic.py", line 32, in <module>
    import mako.template
ImportError: No module named mako.template
```
The package is the correct one, I tested it with
``` sh
nix-shell -p pythonPackages.Mako --pure --run 'python -c "import mako.template"'
```
So, what am I missing?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17442
