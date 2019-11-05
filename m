From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keepassxc: aborting with `libgcc_s.so.1 must be installed for pthread_cancel to work`
Date: Tue, 05 Nov 2019 05:23:36 +0000
Message-ID: <72818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72818
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Opening or creating a password database using Argon2 KDF with KeePassXC 2.5.0 aborts with message `libgcc_s.so.1 must be installed for pthread_cancel to work`.

**To Reproduce**

Steps to reproduce the behavior:

1. Open `keepassxc`.
2. Select menu `Database` → `New database...`.
3. Press `Continue` button.
4. Press `Advanced Settings` button.
5. Make sure `Argon2 (KDBX 4 - recommended)` is selected for `Key Derivation Function`.
6. Press `Benchmark 1-second delay`.

This results in crashing with the following message:
```
libgcc_s.so.1 must be installed for pthread_cancel to work
Aborted
```

**Expected behavior**

It continues without aborting.

**Additional context**

Running with `LD_LIBRARY_PATH` does not help:
` LD_LIBRARY_PATH=/nix/store/ddkfn28jz1xhn7czbxrliiq3ap4m5mln-gcc-8.3.0-lib/lib keepassxc`

Old version 2.4.3 worked without errors (the current version is 2.5.0).

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.79, NixOS, 19.09.840.8bf142e001b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.840.8bf142e001b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: keepassxc, libargon2
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72818
