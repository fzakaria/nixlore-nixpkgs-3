From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python 3 dependency bloat
Date: Tue, 12 Jan 2016 13:17:01 +0000
Message-ID: <12333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12333
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The closure of the Python 3 package is much bigger than Python 2:

```
$ du -sch $(nix-store -qR $(nix-build -A python27))
110M    total

$ du -sch $(nix-store -qR $(nix-build -A python34))
269M    total
```

This is primarily due to the dependency on TCL/TK, which pulls in libX11 and other X11 libraries.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12333
