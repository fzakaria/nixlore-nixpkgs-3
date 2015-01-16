From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] Add package: luakit
Date: Fri, 16 Jan 2015 14:36:07 +0000
Message-ID: <5805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5805
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**This is WIP**

Package: luakit

It already builds, though when running luakit it fails with the following trace (which is a runtime error):

```
/home/m/.config/luakit/rc.lua:5: module 'lfs' not found:
        no field package.preload['lfs']
        no file './lfs.lua'
        no file '/nix/store/yp6izadskypdvbnpxmv1a0adhibvqnhf-luajit-2.0.3/share/luajit-2.0.3/lfs.lua'
        no file '/usr/local/share/lua/5.1/lfs.lua'
        no file '/usr/local/share/lua/5.1/lfs/init.lua'
        no file '/nix/store/yp6izadskypdvbnpxmv1a0adhibvqnhf-luajit-2.0.3/share/lua/5.1/lfs.lua'
        no file '/nix/store/yp6izadskypdvbnpxmv1a0adhibvqnhf-luajit-2.0.3/share/lua/5.1/lfs/init.lua'
        no file './lib/lfs.lua'
        no file './lib/lfs/init.lua'
        no file './config/lfs.lua'
        no file './config/lfs/init.lua'
        no file '/home/m/.config/luakit/lfs.lua'
        no file '/home/m/.config/luakit/lfs/init.lua'
        no file '/home/m/.nix-profile/etc/xdg/luakit/lfs.lua'
        no file '/home/m/.nix-profile/etc/xdg/luakit/lfs/init.lua'
        no file '/nix/var/nix/profiles/default/etc/xdg/luakit/lfs.lua'
        no file '/nix/var/nix/profiles/default/etc/xdg/luakit/lfs/init.lua'
        no file '/run/current-system/sw/etc/xdg/luakit/lfs.lua'
        no file '/run/current-system/sw/etc/xdg/luakit/lfs/init.lua'
        no file '/nix/store/lkxnbqcz2n5r721w9nyiwk93krzrzrs7-luakit-2012.09.13/share/luakit/lib/lfs.lua'
        no file '/nix/store/lkxnbqcz2n5r721w9nyiwk93krzrzrs7-luakit-2012.09.13/share/luakit/lib/lfs/init.lua'
        no file './lfs.so'
        no file '/usr/local/lib/lua/5.1/lfs.so'
        no file '/nix/store/yp6izadskypdvbnpxmv1a0adhibvqnhf-luajit-2.0.3/lib/lua/5.1/lfs.so'
        no file '/usr/local/lib/lua/5.1/loadall.so'
[    0.018698] E: luakit: main:189: no windows spawned by rc file, exiting
```

My luakit configuration is the default.

@flosse maybe you can help, you packaged a lua package?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5805
base-commit: 1d9d947c25fe5fe4bb96cfc9785f19cd70afb418
