From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add a cleaner way to make package wrappers
Date: Sat, 20 Feb 2016 23:05:15 +0000
Message-ID: <13156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13156
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current way to make packages wrappers is to use a `*-with-plugins` package.

The original `*-with-plugin` package, [`pidgin-with-plugins`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/pidgin/wrapper.nix) is mentioning that part of the code could be avoided if `buildEnv` created the directories.

It feels like the wrapper code could be factored out in a cleaner `stdenv.mkWrapper` function.

List of packages currently using this technique:
- `./pkgs/applications/audio/deadbeef/wrapper.nix`
- `./pkgs/applications/audio/puredata/wrapper.nix`
- `./pkgs/applications/networking/instant-messengers/pidgin/wrapper.nix`
- `./pkgs/tools/inputmethods/fcitx/wrapper.nix`
- `./pkgs/tools/inputmethods/ibus/wrapper.nix`
- `./pkgs/applications/misc/rxvt_unicode/wrapper.nix`

Wrappers also raise lint issues (cf #11254 ) that could be fixed by inheriting some of the base package meta attributes:

```
22:06:18.262 > ibus-with-plugins: Lacks a maintainer
22:06:18.263 > ibus-with-plugins: Lacks a platform
22:06:18.263 > ibus-with-plugins: Lacks a license
22:06:18.263 > ibus-with-plugins: Lacks a description
```

cc `pidgin-with-plugins` creator @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13156
