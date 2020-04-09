From: "shmish111" <shmish111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gyp: No Xcode or CLT version detected! when using nodePackages version of node-gyp
Date: Thu, 09 Apr 2020 10:24:32 +0000
Message-ID: <84797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84797
X-GitHub-Login: shmish111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
node-gyp causes `gyp: No Xcode or CLT version detected!` if you use the version in `nodePackages_10_x` but it works if you use the version in `nodejs-10_x`.

**To Reproduce**
Steps to reproduce the behavior:
1. Build a derivation that uses the `node-gyp` command on an OSX machine

**Expected behavior**
Build succeeds

**Additional context**
The fix was added for the nodejs version here https://github.com/NixOS/nixpkgs/pull/57632/files but not for the nodePackages version. I have an example in my project here https://github.com/input-output-hk/plutus/pull/1961/files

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
GitHub: https://github.com/NixOS/nixpkgs/issues/84797
