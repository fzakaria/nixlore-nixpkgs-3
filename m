From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [19.03] graylog: 3.0.1 -> 3.0.2
Date: Wed, 22 May 2019 08:04:27 +0000
Message-ID: <61864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61864
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d537c4ce4621cfe0a6ed588438a6b4a6a6ca196f)
Reason: The update fixes a bug with the handling of quoted PaloAlto input values.

###### Motivation for this change
Equivalent of PR #61862:
Bugfix for PaloAlto input: http://docs.graylog.org/en/3.0/pages/changelog.html#graylog-3-0-2
Bug also affects users on 19.03 so it should be backported (minor release, no impact on anything else expected)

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
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61864
base-commit: 23a3bda4da71f6f6a7a248c593e14c838b75d40b
