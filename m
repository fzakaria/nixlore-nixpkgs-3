From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Not allowed to have a loginless system
Date: Thu, 07 Nov 2019 22:07:05 +0000
Message-ID: <73003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73003
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
There are reasons to want a system, that has no user that can log in by SSH or with their password, for example in a declarative container

**To Reproduce**
Steps to reproduce the behavior:
1. set up a minimal declarative container
2. set `users.mutableUsers = false;`
3. nix asserts that I will be locked out from the system and refuses to build the configuration with
```
building Nix...
building the system configuration...
error:
Failed assertions:
- Neither the root account nor any wheel user has a password or SSH authorized key.
You must set one to prevent being locked out of your system.
```

**Expected behavior**
nix generates me a container that I can log in with `nixos-container root-login $containername`, or maybe I don't want to log into it at all (because it's a disposable VM or something of the like). I think there should be a check whether the generated system is a container and an additional "I know what I'm doing" override for other cases. I'll create a PR once we agreed on what's best.


Maintainer information:
```
yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: containers
```

Code causing the problem: https://github.com/NixOS/nixpkgs/blob/6445a7cf7d471e8629011b53d8a4a6999e68f7cc/nixos/modules/config/users-groups.nix#L576

mentioning @edolstra since you added the check.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73003
