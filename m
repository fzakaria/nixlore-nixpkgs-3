From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't set RTC to local
Date: Sat, 22 Sep 2018 12:43:09 +0000
Message-ID: <47165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47165
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Setting the Linux clock to local instead of UTC is a common workaround for dual booting systems with windows. The alternative, configuring windows to use UTC, is not very well supported, and many applications that simply assume the system clock is local will just not work.

See [this link](https://www.howtogeek.com/323390/how-to-fix-windows-and-linux-showing-different-times-when-dual-booting/) for a blog post outlining this.

Given that...
```
❯ timedatectl set-local-rtc 1 --adjust-system-clock
Failed to set local RTC: Changing system settings via systemd is not supported on NixOS.
```

... and there is no NixOS option for this, what would the best approach be?

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.8, NixOS, 19.03.git.4f32521 (Koi)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-19.03pre152634.218ce4de508"`
 - channels(chris): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47165
