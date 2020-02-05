From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error work systemd-sysctl service with kernel 5.5 and hardened profile
Date: Wed, 05 Feb 2020 21:34:59 +0000
Message-ID: <79294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79294
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps to reproduce the behavior:
1. Enable hardened profile
2. Use kernel 5.5

Error:
```
systemd-sysctl[25177]: Couldn't write '0' to 'net/core/bpf_jit_enable': Invalid argument
systemd-sysctl[25177]: Couldn't write '16' to 'vm/mmap_rnd_compat_bits', ignoring: No such file or directory
```

Metadata:
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.1-hardened, NixOS, 20.03.git.446bffd (Markhor)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

сс @joachifm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79294
