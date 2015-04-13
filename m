From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrapPythonPrograms breaks python script
Date: Mon, 13 Apr 2015 19:28:41 +0000
Message-ID: <7366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7366
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following script is broken by wrapPythonPrograms: https://github.com/mhagger/git-imerge/blob/master/git-imerge

It fails with:

```
File "/nix/store/gk7y6vigxhmw26hv5pgzas3vf1gx4982-git-imerge-0.7.0/bin/.git-imerge-wrapped", line 67
    from __future__ import absolute_import
SyntaxError: from __future__ imports must occur at the beginning of the file
```

because `import sys; sys.argv[0] = 'git-imerge'` was inserted directly above the docstring, which is above the `from __future__` imports.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7366
