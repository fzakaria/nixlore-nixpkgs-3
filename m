From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Meson produces incorrect rpath for local libraries
Date: Sat, 04 Nov 2017 01:12:41 +0000
Message-ID: <31222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31222
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Dejà dup requires a custom library in `$ORIGIN/../lib/deja-dup` but meson, for some reason, adds `$ORIGIN/../libdeja` to the `rpath`:

```
$ chrpath --list result/bin/.deja-dup-wrapped 
result/bin/.deja-dup-wrapped: RUNPATH=$ORIGIN/../libdeja:$ORIGIN/widgets:XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX:/nix/store/d9s2m4fs3m8ifngnkzmpik6li1yqy0z9-glib-2.54.1/lib:/nix/store/hn0h1dfhap9dm69ns6fjqicip05ripkh-gtk+3-3.22.24/lib:/nix/store/m4bj2aya32k8jj93a81acj6ixwp82lh5-pango-1.40.12/lib:/nix/store/4pbw7113798fd5n7n1azfql3d6mcs7cm-atk-2.26.0/lib:/nix/store/jj2agpnlyv1km4p7d7gqh1z4k3lbjfsa-libsecret-0.18.5/lib:/nix/store/03v97inn212jf1lychvsz2if6f1n4wzb-glibc-2.25-49/lib
```

If I remove the [`postPatch` attribute](https://github.com/NixOS/nixpkgs/blob/0ce1067b18af17a8a7a36b4570814adbbb8e516c/pkgs/development/tools/build-managers/meson/default.nix#L21-L23), the path to the custom library is in `rpath` but then we do not have the global ones:

```
$ chrpath --list result/bin/.deja-dup-wrapped 
result/bin/.deja-dup-wrapped: RUNPATH=/nix/store/xb23lkk89hdh6g160daankb7cvspw49s-deja-dup-36.3/lib/deja-dup
```

### Steps to reproduce
```
git fetch upstream pull/31219/head:deja-dup-rpath
git checkout deja-dup-rpath
nix-build -A deja-dup
chrpath --list result/bin/.deja-dup-wrapped
```

## Technical details

* System: 18.03.git.27e00b4 (Impala)
* Nix version: 1.11.15
* Nixpkgs version: 5cfd049a0304c807a2ed2f7d3cf55c23cd103305
* Sandboxing enabled: true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31222
