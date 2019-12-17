From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_[RFC]_mkDerivation:_support_version_suffix,_which_i?= =?utf-8?q?s_part_of_derivation_nam=E2=80=A6?=
Date: Tue, 17 Dec 2019 08:40:34 +0000
Message-ID: <75813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75813
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mkDerivation: support version suffix, which is part of derivation name but is not part of meta.name.

Inspired by https://github.com/NixOS/nixpkgs/issues/73228
Helps with https://github.com/NixOS/nixpkgs/issues/74494
cc @AMDmi3 if this makes life easier for Repology.

cc @davidak 
```
$ for x in \
     amarok dsseries purple-discord QuadProgpp mkl bazel-remote postgresql nix nixFlakes\
  ; do nix eval -f. $x.meta.name; done
```

Previous `meta.name` (published to Repology):
```
"amarok-2.9.0-20190824"
"libsane-dsseries-1.0.5-1"
"purple-discord-unstable-2018-04-10"
"QuadProgpp-4b6bd65f09fbff99c172a86d6e96ca74449b323f"
"mkl-2019.5.281"
"bazel-remote-2019-01-12"
"postgresql-11.6"
"nix-2.3.1"
"nix-2.4pre20191022_9cac895"
```
New `meta.name`:
```
"amarok-2.9.1pre"
"libsane-dsseries-1.0.5-1"
"purple-discord-2018.04.10"
"QuadProgpp-1.2.2pre"
"mkl-2019.5.281"
"bazel-remote-2019.01.12"
"postgresql-11.6"
"nix-2.3.1"
"nix-2.4pre"
```
----


Previous names:
```
"amarok-2.9.0-20190824"
"libsane-dsseries-1.0.5-1"
"purple-discord-unstable-2018-04-10"
"QuadProgpp-4b6bd65f09fbff99c172a86d6e96ca74449b323f"
"mkl-2019.5.281"
"bazel-remote-2019-01-12"
"postgresql-11.6"
"nix-2.3.1"
"nix-2.4pre20191022_9cac895"
```

New names:
```
"amarok-2.9.1pre20190824"
"libsane-dsseries-1.0.5-1"
"purple-discord-2018.04.10_9a97886"
"QuadProgpp-1.2.2pre_4b6bd65"
"mkl-2019.5.281"
"bazel-remote-2019.01.12"
"postgresql-11.6.p6"
"nix-2.3.1"
"nix-2.4pre20191022_9cac895"
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75813
base-commit: a52749e797d37aae31542ff7681a15f9c3ad3718
