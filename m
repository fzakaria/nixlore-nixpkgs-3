From: "michalpalka" <michalpalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xen service: Fix removing netfilter rules while stopping xen-bridge
Date: Thu, 11 May 2017 09:57:34 +0000
Message-ID: <25700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25700
X-GitHub-Login: michalpalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a bug in the stopping script for the `xen-bridge` service,
which caused the script to crash and fail to remove some
netfilter rules.

###### Motivation for this change

Currently, stopping the `xen-bridge` service results in the following error messages being logged by `systemd`, and two `netfilter` rules not being removed.

```
May 11 08:14:27 nixos systemd[1]: xen-bridge.service: Control process exited, code=exited status=1
May 11 08:14:27 nixos systemd[1]: Stopped Xen bridge.
May 11 08:14:27 nixos systemd[1]: xen-bridge.service: Unit entered failed state.
May 11 08:14:27 nixos systemd[1]: xen-bridge.service: Failed with result 'exit-code'.
```

This pull request corrects the commands that remove the `netfilter` rules.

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25700
base-commit: b07e04882e325001f23d8c9fa671079ae0e11d5f
