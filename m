From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam fails to start: `glXChooseVisual failed`
Date: Mon, 18 May 2020 21:25:24 +0000
Message-ID: <88092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88092
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Steam fails to start with `Assertion Failed: Fatal Error: glXChooseVisual failed`.

**To Reproduce**
Steps to reproduce the behavior:
1. Install [steam](https://nixos.org/nixos/packages.html?attr=steam&channel=nixpkgs-unstable&query=steam) via nix.
2. Try running steam.

**Expected behavior**
Expected Steam to start.

**Screenshots**
![Screenshot from 2020-05-18 13-26-56](https://user-images.githubusercontent.com/226872/82260799-c2824600-9912-11ea-87a4-0787bb55b8be.png)

**Additional context**
Output and strace output here: https://gist.github.com/samuela/f8473d28d700a3fb36aaf9299f3cf7eb.

**Notify maintainers**

@jagajaga

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
skainswo@skainswo-X58A-UD3R:~$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.0-51-generic, Ubuntu, 18.04.4 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(skainswo): `"home-manager, nixpkgs-20.09pre226070.6feee80de09"`
 - nixpkgs: `/home/skainswo/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: steam
# a list of nixos modules affected by the problem
module: steam
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88092
