From: "tari" <tari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flexget: incompatible update to html5lib
Date: Sat, 31 Dec 2016 07:55:59 +0000
Message-ID: <21542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21542
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The security update to html5lib in #21299 broke flexget since there was a breaking API change in 1.0b9 ("Move filters._base, treebuilder._base, and treewalkers._base to .base to clarify their status as public.") that isn't compatible with beautifulsoup before 4.5.

The version of flexget currently packaged is very old and requires a version of beautifulsoup that doesn't work with this html5lib, so I think the best solution is to upgrade flexget. Packaging html5lib 1.0b8 for flexget is also an option- I'm not sure if the security issue fixed in 1.0b9 is exploitable through flexget though.

### Steps to reproduce

Run flexget. It dies with an exception:
```
AttributeError: 'module' object has no attribute '_base'
Traceback (most recent call last):
  File "/nix/store/cxchhrapna5h2779ys5gbgrjzd6g1fsp-python2.7-FlexGet-1.2.337/bin/.flexget-wrapped", line 12, in <module>
    sys.exit(main())
  File "/nix/store/cxchhrapna5h2779ys5gbgrjzd6g1fsp-python2.7-FlexGet-1.2.337/lib/python2.7/site-packages/flexget/__init__.py", line 37, in main
    manager.start()
  File "/nix/store/cxchhrapna5h2779ys5gbgrjzd6g1fsp-python2.7-FlexGet-1.2.337/lib/python2.7/site-packages/flexget/manager.py", line 309, in start
    self.initialize()
  File "/nix/store/cxchhrapna5h2779ys5gbgrjzd6g1fsp-python2.7-FlexGet-1.2.337/lib/python2.7/site-packages/flexget/manager.py", line 183, in initialize
    plugin.load_plugins(extra_dirs=[os.path.join(self.config_base, 'plugins')])
  File "/nix/store/cxchhrapna5h2779ys5gbgrjzd6g1fsp-python2.7-FlexGet-1.2.337/lib/python2.7/site-packages/flexget/plugin.py", line 430, in load_plugins
    _load_plugins_from_dirs(extra_dirs)
  File "/nix/store/cxchhrapna5h2779ys5gbgrjzd6g1fsp-python2.7-FlexGet-1.2.337/lib/python2.7/site-packages/flexget/plugin.py", line 386, in _load_plugins_from_dirs
    __import__(module_name)
  File "/nix/store/cxchhrapna5h2779ys5gbgrjzd6g1fsp-python2.7-FlexGet-1.2.337/lib/python2.7/site-packages/flexget/plugins/urlrewrite_iptorrents.py", line 13, in <module>
    from flexget.utils.soup import get_soup
  File "/nix/store/cxchhrapna5h2779ys5gbgrjzd6g1fsp-python2.7-FlexGet-1.2.337/lib/python2.7/site-packages/flexget/utils/soup.py", line 2, in <module>
    from bs4 import BeautifulSoup
  File "/nix/store/94ywxnyab0iagx2ifsjl7irxcs7sdl00-python2.7-beautifulsoup4-4.1.3/lib/python2.7/site-packages/bs4/__init__.py", line 29, in <module>
    from .builder import builder_registry
  File "/nix/store/94ywxnyab0iagx2ifsjl7irxcs7sdl00-python2.7-beautifulsoup4-4.1.3/lib/python2.7/site-packages/bs4/builder/__init__.py", line 306, in <module>
    from . import _html5lib
  File "/nix/store/94ywxnyab0iagx2ifsjl7irxcs7sdl00-python2.7-beautifulsoup4-4.1.3/lib/python2.7/site-packages/bs4/builder/_html5lib.py", line 57, in <module>
    class TreeBuilderForHtml5lib(html5lib.treebuilders._base.TreeBuilder):
AttributeError: 'module' object has no attribute '_base'
```
## Technical details

Discovered on NixOS 16.09, should be present in master but have not tested.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21542
