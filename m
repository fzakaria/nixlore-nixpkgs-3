From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Option for generators.toINI to preserve order
Date: Sat, 07 Mar 2020 16:10:50 +0000
Message-ID: <81986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81986
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I use `generators.toINI` and my source data has an intentional order. It would be helpful if the result has also this order. An option would be fine but would it harm anyone if it would be default behavior?

**To Reproduce**
Steps to reproduce the behavior:
1. `$ echo 'lib.generators.toINI {} { general = { user="test"; password="secret"; host="localhost"; }; }' | nix repl '<nixpkgs>'`

`"[general]\nhost=localhost\npassword=secret\nuser=test\n"`

(the order seems alphabetical)

**Expected behavior**

`$ echo 'lib.generators.toINI { preserveOrder = true; } { general = { user="test"; password="secret"; host="localhost"; }; }' | nix repl '<nixpkgs>'`

`"[general]user=test\npassword=secret\nhost=localhost\n"`

Would that be possible somehow or does Nix evaluate the data as unordered set?

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.107, NixOS, 19.09.2196.00115f2f9c7 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(davidak): `""`
 - channels(root): `"nixos-19.09.2196.00115f2f9c7, nixos-hardware, nixos-unstable-20.09pre215702.1459b34afa9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: lib.generators.toINI
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81986
