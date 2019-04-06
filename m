From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildFHSUserEnv dns broken when hosts resolv.conf is a symlink
Date: Sat, 06 Apr 2019 21:23:56 +0000
Message-ID: <59086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59086
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using buildFHSUserEnv in a (unprivileged) nix installation on a debian host system generates the following sequences of symlinks (in the fhs environment) for me:
`/etc/resolv.conf
-> /nix/store/[...]-usr-target/etc/resolv.conf
-> /nix/store/[...]-chrootenv-etc/etc/resolv.conf
-> /host/etc/resolv.conf
-> /etc/resolvconf/run/resolv.conf`
The last one comes from the host system and is invalid inside the sandbox (it should now point to /host/etc/resolvconf/run/resolv.conf).

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.0-8-amd64, Debian GNU/Linux, 9 (stretch)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`

on nixpkgs-19.09pre173080.1222e289b50

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59086
