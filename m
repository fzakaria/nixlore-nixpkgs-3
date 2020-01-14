From: "mikesperber" <mikesperber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unbreak vagrant on macOS
Date: Tue, 14 Jan 2020 12:14:27 +0000
Message-ID: <77671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77671
X-GitHub-Login: mikesperber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The installation of vagrant on macOS fails with:
```
mv: cannot move '/nix/store/n8dcvcrjrz84rcgnsq28k6z7bjx01xr5-vagrant-2.2.6/lib/ruby/gems/2.6.0/gems/bcrypt_pbkdf-1.0.1.new' to '/nix/store/n8dcvcrjrz84rcgnsq28k6z7bjx01xr5-vagrant-2.2.6/lib/ruby/gems/2.6.0/gems/bcrypt_pbkdf-1.0.1': Permission denied
builder for '/nix/store/b0niyw0xcqlkqsp1x92n7i23daa718qc-vagrant-2.2.6.drv' failed with exit code 1
cannot build derivation '/nix/store/9a8wcaalih7nx3w4k7kp0iv0807fjrxy-vagrant-2.2.6.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9a8wcaalih7nx3w4k7kp0iv0807fjrxy-vagrant-2.2.6.drv' failed
```
Pull request forthcoming.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build <nixpkgs> -A vagrant`

**Expected behavior**
Installs.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
This was caused by #76765.

**Metadata**

 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.2.0, macOS 10.15.2`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.2`
 - channels(sperber): `"nixpkgs-16.03pre70724.d4bebcb"`
 - nixpkgs: `/Users/sperber/build/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77671
