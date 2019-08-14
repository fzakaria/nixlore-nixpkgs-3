From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/oxidized: Use symlinks for config files
Date: Wed, 14 Aug 2019 09:36:21 +0000
Message-ID: <66612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66612
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old `cp` suffers from a permission issue on the 2nd start of the service.
The files were copied from the read-only nix store. On the 2nd start of the service the `cp` failed.
The new version force creates a symlink which does not suffer from this.

###### Motivation for this change
The oxidized service did only start for the first time. All other startup attempts failed:
```
-- Unit oxidized.service has begun starting up.
Aug 14 08:44:40 omniIT-pg02 krg794lqb6z8sbvg5waj2ck1yk5cpr25-unit-script-oxidized-pre-start[1172]: '/nix/store/52knh7571lwsil8j3knyk6wk2dv1fkg4-oxidized-router.db' -> '/var/lib/oxidized/.config/oxidized/router.db'
Aug 14 08:44:40 omniIT-pg02 krg794lqb6z8sbvg5waj2ck1yk5cpr25-unit-script-oxidized-pre-start[1172]: cp: cannot create regular file '/var/lib/oxidized/.config/oxidized/router.db': Permission denied
Aug 14 08:44:40 omniIT-pg02 systemd[1]: oxidized.service: Control process exited, code=exited, status=1/FAILURE
Aug 14 08:44:40 omniIT-pg02 systemd[1]: oxidized.service: Failed with result 'exit-code'.
Aug 14 08:44:40 omniIT-pg02 systemd[1]: Failed to start oxidized.service.
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @WilliButz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66612
base-commit: 757ac88383eafdce101b892f8177bb34cc93b80b
