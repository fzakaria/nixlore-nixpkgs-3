From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/dbus: snapper CLI fails because of failed dbus system-service discovery
Date: Wed, 25 Sep 2019 07:29:57 +0000
Message-ID: <69404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69404
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The nixos snapper tests fails to run (mentioned in [ZHF 19.09](https://github.com/NixOS/nixpkgs/issues/68361)). 
Further inspection shows that this seems to be a DBUS problem. Running the snapper CLI results in
```
Failure (org.freedsktop.DBus.Error.Spawn.ServiceNotFound)
```
The journal indicates that dbus can not find `org.opensuse.Snapper`, even though the snapper module makes bus definitions available to dbus via `services.dbus.packages`.


Further inspecting the failure reveals that the problem started with commit ccd8421dc9da745c2d44013e8f9eccd78cdf5bdc, which was introduced in https://github.com/NixOS/nixpkgs/pull/67363. Reverting the patch on master seems to resolve the problem (reintroduce `"--datadir=/etc"` to dbus).

Note this may affect other tools too that communicate via dbus.

@worldofpeace may be able to help?

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build nixos/tests/snapper.nix` on master or 19.09


Thanks to @ck3d for helping to  track down the problem.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69404
