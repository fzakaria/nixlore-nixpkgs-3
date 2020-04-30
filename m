From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-option doesn't respect NIX_PATH ?
Date: Thu, 30 Apr 2020 09:16:13 +0000
Message-ID: <86381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86381
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
 `NIX_PATH` seems to be ignored?

**To Reproduce**
```

NIX_PATH=nixpkgs=/home/arian/Projects/nixos/nixpkgs nixos-option
terminate called after throwing an instance of 'nix::ThrownError'
  what():  file 'nixos-config' was not found in the Nix search path (add it using $NIX_PATH or -I), at /home/arian/Projects/nixos/nixpkgs/nixos/default.nix:1:60
Aborted (core dumped)
```
**Expected behavior**
Pointing to my fork of nixpkgs using `NIX_PATH` should work.  The application shouldn't coredump

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86381
