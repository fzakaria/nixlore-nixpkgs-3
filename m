From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Magic Python regexp breaks a script
Date: Fri, 10 Jun 2016 22:24:52 +0000
Message-ID: <16133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16133
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

For [this script](https://github.com/eosrei/scfbuild/blob/master/bin/scfbuild) our magic regexp fails, resulting in this:

```
#!/nix/store/ng7iajdrlpa2v0wic6qdaknkrmqn9gli-python-2.7.11/bin/python2
# -*- coding: utf-8 -*-

from __future__ import (absolute_import, division, print_function,
import sys; sys.argv[0] = 'scfbuild'
                        unicode_literals)

import os
import sys
```
### Steps to reproduce
1. Build `pythonPackages.scfbuild` at revision 11b1291eb64500f13171b7b561e073b58246e413
2. Try to run the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16133
