From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openssh: 7.2p1 -> 7.2p2 for OSA x11fwd.adv
Date: Thu, 10 Mar 2016 23:14:49 +0000
Message-ID: <13824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13824
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [x] Built on platform(s): Nix on Arch Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Fixes OpenSSH Security Advisory x11fwd.adv, which is available at
http://www.openssh.com/txt/x11fwd.adv. (I don't see any CVE assigned.)

I tested both openssh and openssh_with_kerberos.

The nox-review script gave me this output:

```
No uncommit changes. Did you mean to use the "--against" option?
```

I don't think I'm using it correctly - how is it supposed to be run?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13824
base-commit: cc53e62644db04ed4536e8bd1b54af1b2ead4d0f
