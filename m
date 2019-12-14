From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mavproxy: init at 1.8.17
Date: Sat, 14 Dec 2019 05:52:06 +0000
Message-ID: <75640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75640
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

MAVProxy is a command line ground control station (GCS) for drones using the standard MAVLink protocol (ie. ArduPilot, PX4). Some GUI GCSs are already included in nixpkgs (QGroundControl, apmplanner2), but MAVProxy includes move development focused functionality that is required for certain use-cases, such as performing software-in-the-loop simulation with ArduPilot.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @wucke13 because you have worked on apmplanner2 and QGroundControl, so might be interested in this package

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75640
base-commit: 856d0a44ec2bb097bd9db6c9363880cf03e06b97
