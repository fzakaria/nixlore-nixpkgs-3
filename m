From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ibus: fix dconf dependency
Date: Wed, 18 Nov 2015 02:41:07 +0000
Message-ID: <11108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11108
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes problem of ibus settings that are not saved on an environment where `dconf` is not installed, by automatically installing `gnome3.dconf` if `programs.ibus.enable` is set to `true`.

Details:

Running `ibus-setup` on an environment where `gnome3.dconf` is not explicitly installed (like xmonad) give the following error and settings are not saved:

```
dconf-WARNING **: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
```

cc ibus maintainer @gebner

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11108
base-commit: 2b694c237b5a19594774420a6929a9470ad81a28
