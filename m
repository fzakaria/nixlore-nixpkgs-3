From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python: auto patch wheels with manylinux RPATH
Date: Fri, 24 Jan 2020 21:13:10 +0000
Message-ID: <78441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78441
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using this for some while now and it works well for me. For now please consider it as RFC because I'm not sure if there is interst in merging it at all and there might be better ways to integrate it into the existing python infrastructure.

What this does is to:
* Patch _pip_ to
  * Scan for ELF files after installing a wheel package
  * Patch a path with the _manylinux1_ libraries into the `RPATH`
  * Patch the interpreter to a valid path if it is an executable
* Bundle the patched _pip_ with python
* Expose the python as `python38Nix`

That means _manylinux1_ compatible wheels can be used on NixOS.
E.g. the following does work with new python package:
```
$ python -m venv venv
$ source venv/bin/activate
$ pip install --only-binary :all: pandas
$ python -c 'import pandas'
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78441
base-commit: dbbbdfd3c2e4fa633efc13be48efe28829d7e5d1
