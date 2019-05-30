From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: New `environment.memoryAllocator.provider` does not apply to daemons
Date: Thu, 30 May 2019 02:52:58 +0000
Message-ID: <62236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62236
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://github.com/NixOS/nixpkgs/pull/60187 from @joachifm introduced the ability to configure the memory allocator used on the system. However, as currently implemented, the chosen allocator is only used by user environments that source /etc/profile. Importantly, systemd units do not implicitly end up using the allocator, which greatly limits the usefulness of the setting for security hardening.

### Steps to reproduce

1. `environment.memoryAllocator.provider = "scudo"; # or whatever you prefer`
2. `grep scudo /proc/xxx/maps` where xxx is the PID of a system daemon exposed to the internet (e.g. sshd).

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.1.5-hardened, NixOS, 19.09.git.024f0fa (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(delroth): `""`
 - nixpkgs: `/nix/store/hwyj31rbiqyyn9lc38l8m8j0rjinqm83-nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62236
