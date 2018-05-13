From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrapPython breaks python programs that uses parantheses around future imports
Date: Sun, 13 May 2018 09:54:18 +0000
Message-ID: <40427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40427
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In the bcc the `future` import spawns across multiple lines:

https://github.com/iovisor/bcc/blob/643356941ed0fe5aa3dbbab81e62f439c644b875/tools/deadlock_detector.py#L47

```python
from __future__ import (
    absolute_import, division, unicode_literals, print_function
)
```

wrapPython will then insert the following code:

```python
from __future__ import (
    absolute_import, division, unicode_literals, print_function
import sys;import site;import functools;sys.argv[0] = '/nix/store/fra846qvw6k6l9lrwc7n7zw4v90rfc38-bcc-0.5.0/share/bcc/tools/deadlock_detector';functools.reduce(lambda k, p: site.addsitedir(p, k), ['/nix/store/fra846qvw6k6l9lrwc7n7zw4v90rfc38-bcc-0.5.0/lib/python2.7/site-packages','/nix/store/fr7xxi5dmnrlvha5gmg3fv92lchy268v-python2.7-netaddr-0.7.19/lib/python2.7/site-packages','/nix/store/4d57d7z2y38k62ibb20iha8d99bqbibw-python2.7-setuptools-39.0.1/lib/python2.7/site-packages'], site._init_pathinfo());
)
```

which is not valid syntax

### Steps to reproduce

build https://github.com/NixOS/nixpkgs/pull/40426/files
and check the deadlock_detector tool

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40427
