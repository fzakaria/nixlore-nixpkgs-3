From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] accountsservice: refactor package and service
Date: Wed, 01 Jun 2016 11:45:56 +0000
Message-ID: <15893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15893
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This makes the following changes to accountsservice:
- Add `nixbld*` to the blacklist (so they will not be listed on login screen, etc)
- Fix a few path to `/run/current-system/sw/...`
- Remove the functions that manipulate `/etc/{passwd, ...}` when `mutableUsers` is set to `false`

I left the functions that modify `/var/lib/AccountsService/` active because these files are not managed by nix and are relevant for desktop environments (icon, etc.)
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

before (`mutableUsers = *`):

```
$ dbus-send --print-reply --system --dest=org.freedesktop.Accounts /org/freedesktop/Accounts org.freedesktop.Accounts.CreateUser string:abc string:"max mustermann" int32:1
Error org.freedesktop.Accounts.Error.Failed: running '/usr/sbin/useradd' failed: Failed to execute child process "/usr/sbin/useradd" (No such file or directory)
```

now (`mutableUsers = true`):

```
$ dbus-send --print-reply --system --dest=org.freedesktop.Accounts /org/freedesktop/Accounts org.freedesktop.Accounts.CreateUser string:abc string:"max mustermann" int32:1
method return time=1464780613.660190 sender=:1.267 -> destination=:1.269 serial=15 reply_serial=2
   object path "/org/freedesktop/Accounts/User1001"
% grep abc /etc/passwd
abc:x:1001:100:max mustermann:/home/abc:/run/current-system/sw/bin/zsh
```

now (`mutableUsers = false`):

```
$ sudo dbus-send --print-reply --system --dest=org.freedesktop.Accounts /org/freedesktop/Accounts org.freedesktop.Accounts.CreateUser string:abc string:"max mustermann" int32:1
Error org.freedesktop.Accounts.Error.NotSupported: Modifying users not supported without users.mutableUsers
```

CC: @pSub

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15893
base-commit: 29a53017a41ee0390e3b6028aadf303d04103fb7
