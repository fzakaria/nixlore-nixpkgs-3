From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycurl: disable flakey memory tests
Date: Sat, 26 Oct 2019 17:54:12 +0000
Message-ID: <72039.c546625294@nixpkgs.nixlore.dev>
In-Reply-To: <72039@nixpkgs.nixlore.dev>
References: <72039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72039#issuecomment-546625294
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[23 built (4 failed), 59 copied (64.4 MiB), 14.8 MiB DL]
error: build of '/nix/store/6bf90vq6bm5p0m5lnqw7k9v16jda2b5l-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72039
4 package failed to build:
python27Packages.thumbor python37Packages.patator python38Packages.nvchecker python38Packages.patator

21 package were build:
pyCA python27Packages.blivet python27Packages.koji python27Packages.osc python27Packages.pycurl python27Packages.pykickstart python27Packages.rpkg python27Packages.urlgrabber python37Packages.bugwarrior python37Packages.koji python37Packages.nvchecker python37Packages.osc python37Packages.pycurl python37Packages.urlgrabber python38Packages.bugwarrior python38Packages.koji python38Packages.osc python38Packages.pycurl python38Packages.urlgrabber system-config-printer udocker
```
the 4 broken, are broken on master:
  broken builds logs
```
[10:52:07] jon@jon-desktop /home/jon/projects/nixpkgs (master)
$ nix build -f . --keep-going python27Packages.thumbor python37Packages.patator python38Packages.nvchecker python38Packages.patator
builder for '/nix/store/58sliyi6fi8dp54d0r5kish0ryl5rzfa-python3.8-pysnmp-4.4.12.drv' failed with exit code 1; last 10 log lines:
  building
  Executing setuptoolsBuildPhase
  Traceback (most recent call last):
    File "nix_run_setup", line 8, in <module>
      exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
    File "setup.py", line 66, in <module>
      observed_version = [int(x) for x in setuptools.__version__.split('.')]
    File "setup.py", line 66, in <listcomp>
      observed_version = [int(x) for x in setuptools.__version__.split('.')]
  ValueError: invalid literal for int() with base 10: 'post20191022'
cannot build derivation '/nix/store/18vd9b1pp7hi7x90v2szpndswm73n688-python3.8-patator-0.7.drv': 1 dependencies couldn't be built
builder for '/nix/store/49sixi010i4f6zk953fk0zg0xyikxc9x-python3.7-pysnmp-4.4.12.drv' failed with exit code 1; last 10 log lines:
  building
  Executing setuptoolsBuildPhase
  Traceback (most recent call last):
    File "nix_run_setup", line 8, in <module>
      exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
    File "setup.py", line 66, in <module>
      observed_version = [int(x) for x in setuptools.__version__.split('.')]
    File "setup.py", line 66, in <listcomp>
      observed_version = [int(x) for x in setuptools.__version__.split('.')]
  ValueError: invalid literal for int() with base 10: 'post20191022'
cannot build derivation '/nix/store/bdd7zm58hrm4zxgf785a7fx4c9z4ai59-python3.7-patator-0.7.drv': 1 dependencies couldn't be built
builder for '/nix/store/ckkriycpas609aah51vv4q17vbza8pz5-python2.7-remotecv-2.2.2.drv' failed with exit code 1; last 10 log lines:
    File "/nix/store/jcs9qj1knjghd07k8xm4mjm0qs12nkgd-python2.7-Pillow-6.2.0/lib/python2.7/site-packages/PIL/Image.py", line 930, in convert
      self.load()
    File "/nix/store/jcs9qj1knjghd07k8xm4mjm0qs12nkgd-python2.7-Pillow-6.2.0/lib/python2.7/site-packages/PIL/ImageFile.py", line 249, in load
      "(%d bytes not processed)" % len(b)
  IOError: image file is truncated (2 bytes not processed)

  ----------------------------------------------------------------------
  Ran 23 tests in 3.295s

  FAILED (errors=3)
cannot build derivation '/nix/store/ndvri99ba6vjvbkpf7cdasv0pkahcmld-python2.7-thumbor-6.7.0.drv': 1 dependencies couldn't be built
builder for '/nix/store/9wpzh2h9kyvwqj450y4h03hcl8y5ki6q-python3.8-python-rapidjson-0.8.0.drv' failed with exit code 1; last 10 log lines:
  E         + [123,123123123123123123123123]

  tests/test_enum.py:22: AssertionError
  =============================== warnings summary ===============================
  /nix/store/sv7c226g55y39ryxnrwxxdg01s184y1p-python3.8-pytest-5.2.1/lib/python3.8/site-packages/_pytest/mark/structures.py:321
    /nix/store/sv7c226g55y39ryxnrwxxdg01s184y1p-python3.8-pytest-5.2.1/lib/python3.8/site-packages/_pytest/mark/structures.py:321: PytestUnknownMarkWarning: Unknown pytest.mark.unit - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/latest/mark.html
      warnings.warn(

  -- Docs: https://docs.pytest.org/en/latest/warnings.html
  ======= 1 failed, 679 passed, 16 skipped, 2 xfailed, 1 warnings in 2.44s =======
cannot build derivation '/nix/store/z1lp4i112cidl030xz0k91kq1l40zrkg-python3.8-structlog-19.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yyr7khz8g643y3b889jmmw2rmzldq7ys-python3.8-nvchecker-1.4.4.drv': 1 dependencies couldn't be built
[0 built (4 failed)]
error: build of '/nix/store/18vd9b1pp7hi7x90v2szpndswm73n688-python3.8-patator-0.7.drv', '/nix/store/bdd7zm58hrm4zxgf785a7fx4c9z4ai59-python3.7-patator-0.7.drv', '/nix/store/ndvri99ba6vjvbkpf7cdasv0pkahcmld-python2.7-thumbor-6.7.0.drv', '/nix/store/yyr7khz8g643y3b889jmmw2rmzldq7ys-python3.8-nvchecker-1.4.4.drv' failed
```
