From: "amazari" <amazari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bitwarden_rs 1.9.1: build failure
Date: Sat, 03 Aug 2019 11:20:52 +0000
Message-ID: <65839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65839
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Trying to install bitwarden_rs from master channel, lettre_email, a dependencies pulled by cargo, fails to compile:
```
error[E0283]: type annotations required: cannot resolve std::string::String: std::convert::AsRef<_>
   --> /build/bitwarden_rs-1.9.0-vendor/lettre_email/src/lib.rs:139:66
    |
139 |         self.header(("Content-Type", format!("{}", content_type).as_ref()))
    |                                                                  ^^^^^^

error: aborting due to previous error
```
**To Reproduce**
Steps to reproduce the behavior:
1. Add
```
services.bitwarden_rs = {
  enable = true;
};
```
to configuration.nix or
```
nix-env -iA bitwarden_rs
```
2. Rebuild configuration

**Expected behavior**
the `bitwarden_rs` binary is build and made available in PATH. Optionaly, it is ran as a systemd service.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.4, NixOS, 19.09pre186857.239fffc90d7 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre186857.239fffc90d7, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.4, NixOS, 19.09pre186857.239fffc90d7 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre186857.239fffc90d7, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: services.bitwarden_rs
```
@marsam @msteen @elseym @c0bw3b @arcnmx

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65839
