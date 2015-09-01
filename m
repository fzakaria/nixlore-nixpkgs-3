From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrapPython mangles some shebang lines
Date: Tue, 01 Sep 2015 11:20:39 +0000
Message-ID: <9593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9593
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, it will rewrite

```
#! /usr/bin/env python2.7
```

to

```
#! /nix/store/ys8vhhxncry5plwzma27vdgz5cv59f2s-python-2.7.10/bin/python2.72.7
```

(note `2.72.7` at the end)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9593
