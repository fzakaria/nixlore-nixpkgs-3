From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] poetry: Fix build with Python 3.8
Date: Sun, 23 Feb 2020 09:15:17 +0000
Message-ID: <80880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80880
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Poetry build with python 3.8 was broken:
```
$ nix-build -E 'with import ./. {}; poetry.override { python = python38; }'
error: value is null while a set was expected, at /nix/store/24kjp6k6piq42jxvzx80imdx0ysz6grz-nixexprs.tar.xz
  /pkgs/development/tools/poetry2nix/poetry2nix/overrides.nix:569:27 (use '--show-trace' to show detailed location information)
```

See https://github.com/nix-community/poetry2nix/issues/50 for further info. The proper fix might take a while to be implemented. This here is only a workaround until then.

Ping @adisbladis 

This PR is sponsored by [Niteo](https://niteo.co/) :sparkles: 

###### Things done

- [x] Checked that the normal Python 3.7 poetry still builds: `nix-build -A poetry`
- [x] Checked that now a Python 3.8 poetry builds with `nix-build -E 'with import ./. {}; poetry.override { python = python38; }'`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80880
base-commit: d4879a69620f4175482c952754d2fb61be72823d
