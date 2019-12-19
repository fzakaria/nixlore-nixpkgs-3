From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Do not depend on pangox_compat
Date: Thu, 19 Dec 2019 00:19:04 +0000
Message-ID: <75909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75909
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pango` recently broke `pangox_compat` package but most packages do not actually need it – they were probably only adding it because `gtkglext` required it. We switched to master branch of gtkglext which fixes lot of issues and also no longer requires *pangox*.

|      package      | builds |   runs  |
|-------------------|--------|---------|
| `gnome2.gtkglext` | ✔️      | 🤷‍♀️️ |
| `pcb`             | ✔️      | ✔️       |
| `k3d`             |  ✔️      |   ✔️      |
| `lutris`          |   ⌛️     |         |
| `desmume`         | ✔️      | ✔️       |
| `anydesk`         | ❌      |         |
| `openmodelica`    |     ❌    |         |

`anydesk` seems to be an exception:

```
result/bin/anydesk: error while loading shared libraries: libpangox-1.0.so.0: cannot open shared object file: No such file or directory
```

but what can we expect from unfree software 😜️


`openmodelica` seems to fail for unrelated reasons:

```
checking LAPACK/BLAS flags... configure: error: dgesv (LAPACK) linking failed using -llapack -lblas
configure: error: ./configure failed for OMCompiler
builder for '/nix/store/2ivdliyd5f5r6xigz6j2z7id7bz9vsfw-openmodelica.drv' failed with exit code 1
```

Fixes: https://github.com/NixOS/nixpkgs/issues/75790

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75909
base-commit: 7af70d8b77b2e0b4314137bac2579a200b473d46
