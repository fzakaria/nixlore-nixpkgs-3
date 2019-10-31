From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/13]_gimp:_2.10.12_=E2=86=92_2.10.14?=
Date: Thu, 31 Oct 2019 22:58:09 +0000
Message-ID: <72386.c548601556@nixpkgs.nixlore.dev>
In-Reply-To: <72386@nixpkgs.nixlore.dev>
References: <72386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72386#issuecomment-548601556
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am seeing the following in the console.
```
Traceback (most recent call last):
  File "/nix/store/cb4y33mrqkmd8aca855kjyks9l9mbkkj-gimp-2.10.12/lib/gimp/2.0/plug-ins/spyro_plus/.spyro_plus.py-wrapped", line 23, in <module>
    import gimpui
  File "/nix/store/cb4y33mrqkmd8aca855kjyks9l9mbkkj-gimp-2.10.12/lib/gimp/2.0/python/gimpui.py", line 33, in <module>
    import gtk, gobject, gimp, gimpcolor
ImportError: No module named gtk
```
It is not a regression, we have it in GIMP 2.10.12 too.

Not sure why that is happening, GIMP itself is wrapped to have `pygtk` in `PYTHONPATH` and spyro does not overwrite the environment variable.
