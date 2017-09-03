From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[Discussion]_On_updating_Leksah_=E2=80=94_and_packages_that_def?= =?utf-8?q?ine_nontrivial_default.nix_in_their_repo?=
Date: Sun, 03 Sep 2017 12:27:27 +0000
Message-ID: <28931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28931
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Nixpkgs’ Leksah definition is broken.

In Leksah itself, we’ve got a non-trivial `default.nix`, which you can see here:

* https://github.com/leksah/leksah/blob/8ed4ea9ff78218c9fad5c3fd27d6632a125e5379/default.nix
* https://github.com/leksah/leksah/blob/8ed4ea9ff78218c9fad5c3fd27d6632a125e5379/shell.nix

There, `nix-build` run from the root directory works well, providing a working `bin/leksah`.

Now, for example, in _my_ `configuration.nix` I do:

```nix
{
  environment.systemPackages = with pkgs; [
    # Leksah
    (import (fetchFromGitHub {
      owner = "leksah";
      repo = "leksah";
      rev = "8ed4ea9ff78218c9fad5c3fd27d6632a125e5379";
      sha256 = "0wh7gx3gqjbvj15zs5n9v033zd33zl466w787pyfrzzz16jaxy8k";
      fetchSubmodules = true;
    }) {})
  ];
}
```

And this works well — for _my_ desktop machine.

Nixpkgs don’t want to allow “import-from-derivation”, cf.
* @peti in https://github.com/NixOS/nixpkgs/pull/24853#issuecomment-293992238,
* @shlevy in https://github.com/shlevy/rfcs/blob/6d3bc9f9f960079e2120030376f50c35cf783e88/rfcs/0008-readonly-recursive-nix.md#alternatives.

So my question is: what to do here?

_Copy-pasting_ Leksah’s `default.nix` to Nixpkgs each time it changes seems a rather… bad idea?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28931
