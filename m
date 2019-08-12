From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pyprof2calltree is hard-coded to Python 2, fails for Python 3 profile results
Date: Mon, 12 Aug 2019 06:50:28 +0000
Message-ID: <66511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66511
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Not really a "bug", but pyprof2calltree is hard-coded to `pythonPackages` and fails for Python 3 profile results with

```
ValueError: bad marshal data (unknown type code)
```

This can be fixed by changing the expression to `python3Packages.callPackage ...`. Not sure what to do here, move the program to `python3Packages` since Python 2 will be EOL anyway?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66511
