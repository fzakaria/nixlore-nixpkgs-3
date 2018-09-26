From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Meson does not run tests in buildPythonPackage
Date: Wed, 26 Sep 2018 13:12:46 +0000
Message-ID: <47390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47390
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `buildPythonPackage` is using `meson`, tests are not run and the following is printed:

```
no Makefile or custom buildPhase, doing nothing
```

This happens because meson setup-hook overrides `checkPhase`:

https://github.com/NixOS/nixpkgs/blob/82f2ae02608549c3d72906787dd104b80a35a8e7/pkgs/development/tools/build-managers/meson/setup-hook.sh#L52

while `buildPythonApplication` expects `installCheckPhase`:

https://github.com/NixOS/nixpkgs/blob/82f2ae02608549c3d72906787dd104b80a35a8e7/pkgs/development/interpreters/python/mk-python-derivation.nix#L87

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47390
