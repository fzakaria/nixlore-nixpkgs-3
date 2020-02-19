From: "DavidTruby" <DavidTruby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Powershell installs x86_64 binary on AArch64
Date: Wed, 19 Feb 2020 10:30:10 +0000
Message-ID: <80523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80523
X-GitHub-Login: DavidTruby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The powershell package installs an x86_64 pwsh binary on AArch64 platforms.

**To Reproduce**
Steps to reproduce the behavior:
[nix-shell:~/f18]$ pwsh
/nix/store/69qycihdml6ijybqc42bpa3crvb26jfy-powershell-6.2.3/bin/pwsh: line 6: /nix/store/69qycihdml6ijybqc42bpa3crvb26jfy-powershell-6.2.3/share/powershell/pwsh: cannot execute binary file: Exec format error
/nix/store/69qycihdml6ijybqc42bpa3crvb26jfy-powershell-6.2.3/bin/pwsh: line 6: /nix/store/69qycihdml6ijybqc42bpa3crvb26jfy-powershell-6.2.3/share/powershell/pwsh: Success

[nix-shell:~/f18]$ file /nix/store/69qycihdml6ijybqc42bpa3crvb26jfy-powershell-6.2.3/share/powershell/pwsh
/nix/store/69qycihdml6ijybqc42bpa3crvb26jfy-powershell-6.2.3/share/powershell/pwsh: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/sto, for GNU/Linux 2.6.32, BuildID[sha1]=4bb02c3fc317dca406ee2c0f7d2d63fa87fc6967, stripped

[nix-shell:~/f18]$ uname -m
aarch64

**Expected behavior**
Powershell should install a binary for the correct architecture

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"aarch64-linux"`
 - host os: `Linux 4.15.0-45-generic, Ubuntu, 18.04.3 LTS (Bionic Beaver)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3`
 - channels(davtru01): `"home-manager, nixpkgs-20.09pre213040.f77e057cda6"`
 - channels(root): `"nixpkgs-20.03pre207249.7e8454fb856, home-manager"`
 - nixpkgs: `/home/davtru01/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80523
