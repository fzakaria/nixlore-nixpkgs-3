From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: buildPythonPackage downloaded packages from PyPI
Date: Thu, 10 Dec 2015 14:39:22 +0000
Message-ID: <11599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11599
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/11595 I noticed that  a single package (`wheel`) built with `buildPythonPackage` was able  to connect and download dependencies from PyPI while it was not supposed to.

In general retrieving dependencies is indeed blocked; you can test this by just removing a build input and see what happens

```
installing
/tmp/nix-build-python2.7-odo-0.3.3.drv-0/odo-0.3.3/dist /tmp/nix-build-python2.7-odo-0.3.3.drv-0/odo-0.3.3
Ignoring indexes: https://pypi.python.org/simple
Processing ./odo-0.3.3-py2-none-any.whl
Collecting networkx (from odo==0.3.3)
  Could not find a version that satisfies the requirement networkx (from odo==0.3.3) (from versions: )
```

That's what we like to see.

However, `wheel` was still able to download its dependencies, and maybe other packages are capable of doing this as well...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11599
