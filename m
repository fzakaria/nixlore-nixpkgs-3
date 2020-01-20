From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: morph: deploy fails
Date: Mon, 20 Jan 2020 13:00:46 +0000
Message-ID: <78106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78106
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Morph doesn't work without ssh installed/present on the system.

**To Reproduce**
Steps to reproduce the behavior:
1. nix-shell --pure -p morph
2. morph build something

**Expected behavior**
Morph builds something

**Screenshots**

```
[nix-shell:/home/b1000101]$ morph build  
panic: Missing dependencies: nix, scp, ssh

goroutine 1 [running]:
main.init.0()
	/build/go/src/github.com/dbcdk/morph/morph.go:212 +0x104
```

**Additional context**

**Metadata**
NicksOhAss:~$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.97, NixOS, 19.09.1914.d14cea0dec2 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.1914.d14cea0dec2"`
 - channels(b1000101): `"unstable-20.03pre209574.2628f20267d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78106
