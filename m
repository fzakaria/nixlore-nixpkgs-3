From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: IPAddressDeny=any present when firewall is disabled
Date: Wed, 30 May 2018 09:29:38 +0000
Message-ID: <41250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41250
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I see the following warning when I have  `networking.firewall.enable = false;` on an AWS xen based system.

```
File /nix/store/cya0k4g78bd518wzgqghkk6srlvl2jgv-systemd-237/example/systemd/system/systemd-udevd.service:34 configures an IP firewall (IPAddressDeny=any), but the local system does not support BPF/cgroup based firewalling.
```

### Steps to reproduce
Unknown, probably easy.      

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 18.03.git.fdb5ba4 (Impala)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41250
