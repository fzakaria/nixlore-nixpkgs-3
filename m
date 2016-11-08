From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] steam: fix crash at startup with open source radeon drivers
Date: Tue, 08 Nov 2016 23:51:17 +0000
Message-ID: <20269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20269
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is basically a port of [this fix from OpenSUSE](https://bugzilla.opensuse.org/show_bug.cgi?id=988273).

Steam ships statically linked with a version of libcrypto that conflics with the one dynamically loaded by radeonsi_dri.so.

This provides a compatible one (w/ engine disabled, cpuid fix) and links it into the steam runtime.

The error looks like:

```
steam.sh: line 713: 7842 Segmentation fault (core dumped) 
```

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20269
base-commit: 58bda5e9a3432a777f9fa8e535cad814d996aeed
