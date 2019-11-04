From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vault module doesn't support file backend properly
Date: Mon, 04 Nov 2019 17:01:08 +0000
Message-ID: <72786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72786
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Using backend `file` in the vault module leads to a failure to build

**To Reproduce**
Steps to reproduce the behavior:
1. set `services.vault.storageBackend` to `"file"`
2. `nixos-rebuild build`
3. Fails with an error concerning systemd.tmpfiles.rules:
```
error: The option value `systemd.tmpfiles.rules.[definition 4-entry 1]' in `/var/src/nixpkgs/nixos/modules/services/security/vault.nix' is not of type `string'.
```

**Expected behavior**
Machine configuration builds successfully

**Additional context**
Discovered this  while trying out another backend than `inmem` for vault module.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- services.vault.storageBackend
# a list of nixos modules affected by the problem
module:
- vault
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72786
