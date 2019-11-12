From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Joker is broken in nixos-19.09
Date: Tue, 12 Nov 2019 19:55:32 +0000
Message-ID: <73305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73305
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Joker segfaults in NixOS `19.09.1172.2d896998dc9`.

```sh
$  joker                                                                                                                         16:53:43
panic: runtime error: slice bounds out of range

goroutine 1 [running]:
github.com/candid82/joker/core.extractInt(...)
	/build/source/core/pack.go:199
github.com/candid82/joker/core.UnpackHeader(0x0, 0x0, 0x0, 0xc000126150, 0xc0000ca240, 0xc00010e9a0, 0x4e000000008a11e0, 0xc0001a9c01)
	/build/source/core/pack.go:102 +0x79e
github.com/candid82/joker/core.processData(0x0, 0x0, 0x0)
	/build/source/core/procs.go:1668 +0xd5
github.com/candid82/joker/core.ProcessCoreData(...)
	/build/source/core/procs.go:1678
main.main()
	/build/source/main.go:569 +0x3a4
```

**To Reproduce**
Steps to reproduce the behavior:
1. Install joker with `nix-env -iA nixos.joker`
2. Run it with `joker`

**Expected behavior**
It should run without segfaulting.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.82, NixOS, 19.09.1172.2d896998dc9 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1172.2d896998dc9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: nixos.joker
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73305
