From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NIX_SSHOPTS not passed properly to nix-build in nixos-rebuild.sh
Date: Fri, 14 Feb 2020 21:53:39 +0000
Message-ID: <80142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80142
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When running
```
export NIX_SSHOPTS="-i /root/.ssh/id_nix_store"
nixos-rebuild switch --upgrade --option extra-binary-caches ssh://nix-ssh@server
```
no public key authentication happens (as shown in log of sshd on server)
stracing showed me that this seems to be the failing call
```
execve("/tmp/nixos-rebuild.Rvox9Q/nix/bin/nix-build", ["nix-build", "<nixpkgs/nixos>", "--no-out-link", "-A", "system", "--option", "extra-binary-caches", "ssh://nix-ssh@server"], 0x1ca2008 /* 56 vars */) = 0
```
I first suspected this to be a `nix`issue, hence my report at https://github.com/NixOS/nix/issues/3314

**To Reproduce**
Steps to reproduce the behavior:
please see https://github.com/NixOS/nix/issues/3314

**Expected behavior**
nixos-rebuiöd should fetch all missing binaries from the ssh-served store, then rebuild the system.

**Additional context**
Add any other context about the problem here.

**Metadata**
Client
```
- system: `"x86_64-linux"`
 - host os: `Linux 4.19.101, NixOS, 19.09.2070.b9cb3b2fb2f (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.2070.b9cb3b2fb2f, unstable-20.03pre212208.8130f3c1c2b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Server
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.102, NixOS, 19.09.2070.b9cb3b2fb2f (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.2070.b9cb3b2fb2f, unstable-20.03pre212208.8130f3c1c2b"`
 - channels(markus): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: system
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80142
