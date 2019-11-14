From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: meson builds failing on i686-linux
Date: Thu, 14 Nov 2019 20:23:40 +0000
Message-ID: <73417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73417
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The channel is currently blocked on the i686-linux minimal ISO not building.
https://hydra.nixos.org/build/106718862

It's both failing at `xorg.xorgproto` and `gtk-doc`

Both of these packages use the meson build system and produce a similar output on failure
```
Project name: xorgproto
Project version: 2019.1

meson.build:21:0: ERROR: Unknown compiler(s): [['/nix/store/38rh09iclvs97fisbgy8fg6wxr33ijr1-gcc-wrapper-8.3.0/bin/cc']]
```

```
Project name: gtk-doc
Project version: 1.32

meson.build:1:0: ERROR: Unknown compiler(s): [['/nix/store/38rh09iclvs97fisbgy8fg6wxr33ijr1-gcc-wrapper-8.3.0/bin/cc']]
```

cc @jtojnar @Ericson2314 @matthewbauer 

---

It's another topic entirely if i686-linux should be able to block channels.
In my opinion, it's not at the same tier of support to be able to have a channel blocking job like this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73417
