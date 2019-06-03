From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sudoers.so permission problem
Date: Mon, 03 Jun 2019 09:38:09 +0000
Message-ID: <62594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62594
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm deploying a postgresql server using NixOps and the postgres post-start script times out. I'm deploying from a Fedora system running a single-user installation of Nix. The underlying issue is this:

```sh
# /nix/store/6jdr28mzyhdl3ca1l4xlvfhp19q1a1y4-sudo-1.8.27/bin/sudo -u postgres psql --port=5432 -d postg
res -c
sudo: error in /etc/sudo.conf, line 0 while loading plugin "sudoers_policy"
sudo: /nix/store/6jdr28mzyhdl3ca1l4xlvfhp19q1a1y4-sudo-1.8.27/libexec/sudo/sudoers.so must be owned by uid 0
sudo: fatal error, unable to load plugins
```
And indeed sudoers.so is not owned by root:

```sh
# ls -lh /nix/store/6jdr28mzyhdl3ca1l4xlvfhp19q1a1y4-sudo-1.8.27/libexec/sudo/sudoers.so
-r--r--r-- 1 1000 users 386K Jan  1  1970 /nix/store/6jdr28mzyhdl3ca1l4xlvfhp19q1a1y4-sudo-1.8.27/libexec/sudo/sudoers.
so
```

The issue seems to be that the permissions from my Fedora system bleed through. The uid/gid of sudoers.so is the same as on my Fedora system (1000/1000). I assume this is a problem in the Nix expression for "sudo", but I'm not sure.

### Steps to reproduce

1. Install Nix as a single-user installation (the default) on any non-Nix Linux distro.
2. Use NixOps to deploy postgres to a Nix system
3. See postgres init script time out.

## Technical details

```sh
# On the system where I run NixOps
% nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.17-200.fc29.x86_64, Fedora, 29 (Workstation Edition)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(julian): `"nixpkgs-19.09pre181045.61f0936d1cd"`
 - nixpkgs: `/home/julian/.nix-defexpr/channels/nixpkgs`
```

cc: @tfc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62594
