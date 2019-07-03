From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] nixos/nscd: DynamicUser and other cleanups
Date: Wed, 03 Jul 2019 22:45:43 +0000
Message-ID: <64268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64268
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I was looking at which users and groups have a `null` value for `uid` or `gid`, and there was only one in a default-configuration `boot.isContainer` build of NixOS: `nscd`. As far as I can tell, that service can use systemd's `DynamicUser` directive instead.

While I was checking that, I found that some very old code in this module doesn't need to exist any more, if I'm not mistaken. So I've included separate commits for those dead-code removals.

###### Things done

I ran:

- `nix-build release.nix -A tests.login.x86_64-linux` (passed)
- `nix-build release.nix -A tests.systemd.x86_64-linux` (passed except the "file system with x-initrd.mount is not unmounted" test fails for me, but it does that without my patches too)

I also built the following expression against this branch and booted it with `systemd-nspawn`:
```
(import <nixpkgs/nixos> {
  configuration = { config, pkgs, ... }: {
    boot.isContainer = true;
    services.mingetty.autologinUser = "root";
  };
}).config.system.build.toplevel
```
Within that container, I verified that:

- `getent` can talk to `nscd`,
- `nscd` is running under a dynamic UID,
- `/run/nscd` and its contents are owned by that UID,
- `/var/db/nscd` doesn't exist but everything still works,
- and the generated `users-groups.json` has no `"uid"` or `"gid"` that is `null`.

---

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64268
base-commit: 6bae45d24f85da0f3cb80db617c6dd65e635893d
