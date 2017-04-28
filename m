From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot link to binary
Date: Fri, 28 Apr 2017 09:47:18 +0000
Message-ID: <25284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25284
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've been trying for days to figure this out and I figured if I asked here someone might be able to point out what is going wrong.

---

So my original problem below with libxkb has been solved thanks to @pbogdan, and now I'm having problems with the keyring. 

I went into detail [below](https://github.com/NixOS/nixpkgs/issues/25284#issuecomment-298204970) but basically I'm unable to figure out how to register this application with the gnome keyring. Preferably I would register it with my kde kwallet, but I think it will only work with a gnome keyring. Maybe someone could correct me if this is wrong.

---

I've  patched a package with patchelf, nylas-mail and all of the libraries have been linked normally except for one, libxkbfile. When I run ldd it's missing, I even tried adding it explicitly with: `patchelf --set-rpath $ffrp:$out/lib:${stdenv.cc.cc.lib}/lib:${xorg.libxkbfile.out}/lib:${lib.makeLibraryPath propagatedBuildInputs }` and it won't add it. 

Here's the full [config](https://github.com/johnramsden/NixOS/blob/dev/software/packages/nylas-mail/default.nix).

### Steps to reproduce

Patch a binary using patchelf, when attempting to run I end up with. 

> Error: libxkbfile.so.1: cannot open shared object file: No such file or directory

The full error can be seen [here](https://github.com/johnramsden/NixOS/commit/2a76db505b7d5c55779d449cfda422e8c02d2e24).

Running ldd on the binary you can see it is clearly not linking to it properly.

```
ldd /nix/store/nxr2gh88biadc7p5qsz43dx8j6yjfanp-packaged-nylas-mail-2.0.16/usr/bin/nylas-mail | grep libxkbfile
```

It brings up nothing.

## Technical details

* System: (NixOS: 17.03.928.69d9061908 (Gorilla))
* Nix version: (nix-env (Nix) 1.11.8)
* Nixpkgs version: ("17.03.928.69d9061908")

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25284
