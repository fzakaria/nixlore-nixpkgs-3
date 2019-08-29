From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-timedated can't start because of missing /etc/localtime
Date: Thu, 29 Aug 2019 08:42:07 +0000
Message-ID: <67673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67673
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Setting `services.localtime.enable = true;` does not do [what it says](https://nixos.org/nixos/options.html#services.localtime.enable) out of the box. After starting the log says

> Failed to get target of /etc/localtime: No such file or directory

(I get the same error message after a reboot.)

**To Reproduce**
Steps to reproduce the behavior:
1. Set `services.localtime.enable = true;`
2. Run `sudo nixos-rebuild switch`

**Expected behavior**

systemd-timedated should start successfully.

**Metadata**
```
$ nix run nixpkgs.nix-info --command nix-info --markdown | sed "s/$USER/username/"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.61, NixOS, 19.03.173198.aeeb30a3b29 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173198.aeeb30a3b29"`
 - channels(username): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67673
