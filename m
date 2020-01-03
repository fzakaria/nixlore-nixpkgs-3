From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Opensnitch: init at 1.0.0b and provide NixOS module
Date: Fri, 03 Jan 2020 19:47:06 +0000
Message-ID: <76897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76897
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Opensnitch seems to be a useful personal firewall application to control (at the moment only outgoing) connections per process/user/destination.
See also: #76610 
###### Things done
The package provides two attributes, the daemon `opensnitchd` and the UI program `opensnitch-ui`, which are built from the same source.

Additionally, a NixOS module is provided which starts the daemon as a system service, and (default behavior) runs the UI process in each user's graphical session as a user service.

Some support is added for generating some predefined rules, as e.g. per-process rules, which have been created via the UI prompt, become obsolete if the store path to a program changes.

Issues:
- Had some problems trying to put the socket file under `/run/...`, so it currently resides under the default `/tmp`
- Permissions of log files, socket file and rules files could be wrong
- Upstream uses version `1.0.0b`, but there seems to be no definitive release.  Since upstream also advertises this as unstable, I added the commit date to the version number

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

*NOTE*:
- Developed and tested the package and the module on 19.09
- Only tested evaluation on master

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76897
base-commit: bef84a3d83f7e30d495f9056224283201927bc63
