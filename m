From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Python: Add missing setuptools dependency to branca
Date: Thu, 26 Dec 2019 17:06:54 +0000
Message-ID: <76543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76543
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @FRidh

Without this dependency then any library which uses branca fails with the following kind of error:
```
Traceback (most recent call last):
  File "/home/matt/map-scraper/funflow-example/store/item-c8b3cf4dd29bb13fed4f6c9ca79271a8bb747d66ae39e57fe1791e025ff8eca9/create-leaflet.py", line 5, in <module>
    import folium
  File "/nix/store/mbajvnm6hx0pgm9cs7zhdlrh0nm235nq-python3-3.7.4-env/lib/python3.7/site-packages/folium/__init__.py", line 5, in <module>
    import branca
  File "/nix/store/mbajvnm6hx0pgm9cs7zhdlrh0nm235nq-python3-3.7.4-env/lib/python3.7/site-packages/branca/__init__.py", line 5, in <module>
    import branca.colormap as colormap
  File "/nix/store/mbajvnm6hx0pgm9cs7zhdlrh0nm235nq-python3-3.7.4-env/lib/python3.7/site-packages/branca/colormap.py", line 14, in <module>
    from branca.element import ENV, Figure, JavascriptLink, MacroElement
  File "/nix/store/mbajvnm6hx0pgm9cs7zhdlrh0nm235nq-python3-3.7.4-env/lib/python3.7/site-packages/branca/element.py", line 20, in <module>
    from .utilities import _camelify, _parse_size, none_max, none_min
  File "/nix/store/mbajvnm6hx0pgm9cs7zhdlrh0nm235nq-python3-3.7.4-env/lib/python3.7/site-packages/branca/utilities.py", line 20, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76543
base-commit: debc253bf3a1aa51a858e91cb93682bab1b434eb
