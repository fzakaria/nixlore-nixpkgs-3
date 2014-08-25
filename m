From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Investigate why Python readline doesn't work in some cases.
Date: Mon, 25 Aug 2014 15:06:07 +0000
Message-ID: <3786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3786
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following works:

`$ nix-shell -p pythonPackages.setuptools -p python.modules.readline -p python --pure`

While creating a `default.nix` with following contents:
```
with import <nixpkgs> { };

buildEnv {
  name = "foo";
  paths = [
    python27
    python27Packages.setuptools
    python.modules.readline
  ];
}
```
And running: `$ $(nix-build --no-out-link)/bin/python` doesn't. Left/right arrows print funny symbols.

cc @chaoflow @garbas @cillianderoiste

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3786
