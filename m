From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] git-cola: add package
Date: Sun, 08 Mar 2015 00:50:34 +0000
Message-ID: <6705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6705
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works here, though it doesn't theme right (I think this is an configuration issue with qt on my system/dotfiles).

This one needed a bit of a workaround for the wrapper. The problem (and workaround) is similar to the one in gpodder.

The head of git-cola looks like:

```
#!/nix/store/8s3nglkv227477q6cpzfr6f2bmaxxm4p-python-2.7.9/bin/python2.7
# -*- python-mode -*-
"""git-cola: The highly caffeinated Git GUI
"""

from __future__ import division, absolute_import, unicode_literals
```

`buildPythonPackage` adds `import sys; sys.argv[0] = "git-cola"`, but it does so in the wrong place. It'll look like:

```
#!/nix/store/8s3nglkv227477q6cpzfr6f2bmaxxm4p-python-2.7.9/bin/python2.7
# -*- python-mode -*-
import sys; sys.argv[0] = "git-cola"
"""git-cola: The highly caffeinated Git GUI
"""

from __future__ import division, absolute_import, unicode_literals
```

It'll place `import sys; sys.argv[0] = "git-cola"` above `from __future__ ...`. This will cause a parse error, since `import __future__` must be the first non-comment python finds.

From what I can tell the problem lays here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/generic/wrap.sh#L32
There it indeed looks for `from __future__` and it also does look for comments in-between, but it doesn't look for comments in string-form, like git-cola does. I wasn't sure how to fix this in wrap.sh, so I reused the workaround that gpodder uses.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6705
base-commit: 0fd3db4ba1d1d6d3a6108970ef96b24853593414
