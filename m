From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages.subliminal fails with `No module named 'pkg_resources'` in 19.09
Date: Mon, 14 Oct 2019 11:43:06 +0000
Message-ID: <71117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71117
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Subliminal (there may be other python packages) doesn't run:
```
Traceback (most recent call last):
  File "/nix/store/2kjlay7b4zkx077643xk3lcbhx3817yg-python3.7-subliminal-2.0.5/bin/.subliminal-wrapped", line 7, in <module>
    from subliminal.cli import subliminal
  File "/nix/store/2kjlay7b4zkx077643xk3lcbhx3817yg-python3.7-subliminal-2.0.5/lib/python3.7/site-packages/subliminal/__init__.py", line 11, in <module>
    from .core import (AsyncProviderPool, ProviderPool, check_video, download_best_subtitles, download_subtitles,
  File "/nix/store/2kjlay7b4zkx077643xk3lcbhx3817yg-python3.7-subliminal-2.0.5/lib/python3.7/site-packages/subliminal/core.py", line 12, in <module>
    from babelfish import Language, LanguageReverseError
  File "/nix/store/ssgfwd3d6npiq7z42ljzzz1x7fp2chaj-python3.7-babelfish-0.5.5/lib/python3.7/site-packages/babelfish/__init__.py", line 20, in <module>
    from .converters import (LanguageConverter, LanguageReverseConverter, LanguageEquivalenceConverter, CountryConverter,
  File "/nix/store/ssgfwd3d6npiq7z42ljzzz1x7fp2chaj-python3.7-babelfish-0.5.5/lib/python3.7/site-packages/babelfish/converters/__init__.py", line 6, in <module>
    from pkg_resources import iter_entry_points, EntryPoint
ModuleNotFoundError: No module named 'pkg_resources'
```
However the same package from master does.

**To Reproduce**
Steps to reproduce the behavior:
1. git checkout release-19.09
2. nix build -f. python3packages.subliminal
3. ./result/bin/subliminal

Maintainer information: no maintainer
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- python2packages.subliminal
- python3packages.subliminal
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71117
