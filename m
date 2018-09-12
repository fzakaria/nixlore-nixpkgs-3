From: "Ekdohibs" <Ekdohibs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ecryptfs is broken with NixOS 18.03
Date: Wed, 12 Sep 2018 15:11:32 +0000
Message-ID: <46575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46575
X-GitHub-Login: Ekdohibs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Ecryptfs doesn't work with NixOS 18.03.
```
$ ecryptfs-mount-private 
Enter your login passphrase:
Inserted auth tok with sig [3a835b169926de15] into the user session keyring
/nix/store/byzxnnj4nc9zrkaiigw7yxyi55r5hl7d-ecryptfs-111/bin/.ecryptfs-mount-private-wrapped: line 69: /run/wrappers/bin/mount.ecryptfs_private: No such file or directory
```

```
$ mount.ecryptfs_private
setreuid: Operation not permitted
```

`ecryptfs-recover-private` however succeeds when run as root.

### Steps to reproduce

Install the ecryptfs package. The problem appears with both user-installed and system-wide install.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.51, NixOS, 18.03.132750.91b286c8935 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(nathanael): `""`
 - channels(root): `"nixos-18.03.132750.91b286c8935, unstable-18.09pre143771.a8c71037e04"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46575
