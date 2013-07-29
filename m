From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Improve Python 3 support
Date: Mon, 29 Jul 2013 13:15:06 +0000
Message-ID: <789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/789
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick todo list for better python3 support:
- [x] provide a way for packages to specify what versions they support (mostly to disable python3)
  - boto
  - eggdeps 
  - zc.buildout 1.7.1
  - pil
  - trac
  - django_*
  - cheetah
- [x] have separate distribution for py3k:
  - pg8000
- [x] unittest2 packaging has issues on py3k (http://hydra.nixos.org/build/5596027/nixlog/1/raw)
- [x] wait for new release that fixed py3k support
  - nose2
  - werkzeug
  - mrbob https://github.com/iElectric/mr.bob/issues/50
  - Babel (has new release, let's wait a bit for things to settle down)
- [x] following packages fail due to https://bitbucket.org/pypa/setuptools/issue/56/unicodedecodeerror-error-when-building
  - dateutil
- [x] Add ZODB4
- [x] pypy relevant, setuptools fails: http://hydra.nixos.org/build/5588727/nixlog/1/raw issue: https://bitbucket.org/pypa/setuptools/issue/50/environment-marker-support-fails-api-tests
- [x] pg8000: remove ez_setup.py line http://hydra.nixos.org/build/5594639/log/raw
- [ ] by default buildPythonPackage should have `namePrefix = ""` and overriden to include python interpreter name only when inside `python*Package.` namespace. Also make clear in documentation that modules go inside python-packages.nix and tools/applications go to normal locations.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/789
