From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_00/11]_gupnp:_1.0.3_=E2=86=92_1.2.0?=
Date: Sat, 16 Mar 2019 01:53:06 +0000
Message-ID: <57736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57736
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Semi-independent part of https://github.com/NixOS/nixpkgs/pull/57027

gupnp-1.2 is incompatible with 1.0 branch, we need to patch the following packages:

- [x] gupnp-igd [MR](https://gitlab.gnome.org/GNOME/gupnp-igd/merge_requests/1)
- [x] dleyna-core [PR](https://github.com/intel/dleyna-core/pull/52)
- [x] ~~grilo-plugins~~ did not use gupnp for a [long time](https://bugzilla.gnome.org/show_bug.cgi?id=733253)
- [x] gupnp-tools [commit](https://gitlab.gnome.org/GNOME/gupnp-tools/commit/41feb3168d3870e0d017c248f20cbe85bc5acde7)
- [x] dleyna-renderer [arch patch](https://git.archlinux.org/svntogit/packages.git/tree/trunk/gupnp-1.2.diff?h=packages/dleyna-renderer&id=30b426a1e0ca5857031ed6296bc192d11bd7c5db) even though the hack looks horrible
- [x] dleyna-server [PR](https://github.com/intel/dleyna-server/pull/161)
- [ ] mate.caja-extensions builds fine without it; @romildo 

Things depending just on gupnp-igd do not need updated as its API did not change.

Other to-dos
- [ ] gupnp-igd tests are stalling https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/gupnp-igd&id=82a89dd605732cdb515443e81a905cc336f7bb1d#n39

cc @hedning @worldofpeace

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57736
base-commit: 2633767b6042d9138b9e219d8eec69700f15110a
