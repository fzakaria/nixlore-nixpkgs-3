From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscodium: Unable to find pkexec or kdesudo.
Date: Thu, 26 Dec 2019 06:27:20 +0000
Message-ID: <76526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76526
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Codium fails to save a file as sudo.

**To Reproduce**
Steps to reproduce the behavior:
1. Open a file that requires administrator privileges in Codium, i.e. `/etc/nixos/configuration.nix`
2. Save the file, it fails due to lack of permissions. Click `Retry as Sudo...`
3. Receive the error: `Failed to save 'configuration.nix': Unable to find pkexec or kdesudo.`

**Metadata**
```
$ nix run nixpkgs.nix-info -c nix-info -m                                                                                                                               
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-ck1, NixOS, 20.03pre206438.a06925d8c60 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre206438.a06925d8c60, nixos-unstable-20.03pre205792.fb1bc1b891f"`
 - channels(nix): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76526
