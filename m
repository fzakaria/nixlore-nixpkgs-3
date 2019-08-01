From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix.maxJobs is broken with "auto"
Date: Thu, 01 Aug 2019 05:49:44 +0000
Message-ID: <65708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65708
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

setting 
  nix.maxJobs = "auto";
Causes
    nix.nrBuildUsers = mkDefault (lib.max 32 cfg.maxJobs);
to fail.

**To Reproduce**
Steps to reproduce the behavior:
1. set nix.maxJobs ="auto" in you nixos config
2. build it
3. ...

**Expected behavior**
A clear and concise description of what you expected to happen.
You should be able to set nix.maxJobs to auto to saturate your cpu cores.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.62, NixOS, 19.09pre-git (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(colin): `""`
 - channels(root): `"nixos-19.09pre186563.b5f5c97f7d6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65708
