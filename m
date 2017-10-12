From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't overrideDerivation on systemd
Date: Thu, 12 Oct 2017 14:44:05 +0000
Message-ID: <30353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30353
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to patch systemd, but already using an empty `overrideDerivation` fails on it:

```
{
  nixpkgs.config.packageOverrides = {
    systemd = pkgs.lib.overrideDerivation pkgs.systemd (oldAttrs: rec {
    });
  };
}
```

`error: attribute ‘udev’ missing, at /home/niklas/src/nixpkgs/pkgs/os-specific/linux/lvm2/default.nix:31:38`

On nixpkgs `dea58ce2`.

Why is that and how to do it right?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30353
