From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] weighttp: fix sha256
Date: Wed, 20 Jul 2016 23:25:49 +0000
Message-ID: <17133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17133
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`weighttp`'s sha256 checksum is wrong. 
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

```
% nix-prefetch-url http://cgit.lighttpd.net/weighttp.git/snapshot/weighttp-0.3.tar.gz
downloading ‘http://cgit.lighttpd.net/weighttp.git/snapshot/weighttp-0.3.tar.gz’... [35/92 KiB, 23.9 KiB/s]
path is ‘/nix/store/2nxna2dpzxn5kf804zf5yzbi1w27cr0x-weighttp-0.3.tar.gz’
09mrpwjnipmxayqzzhs110lipq41nsyk5pwp2rc6wnlj3266g6pi
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17133
base-commit: e2f6c6b9d2e845805b5d95c90190fc4a648a5a03
