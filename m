From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] osinfo-db-tools: 1.6.0 -> 1.7.0, osinfo-db: 20200214 -> 20200515, libosinfo: fix test
Date: Fri, 27 Mar 2020 21:44:49 +0000
Message-ID: <83534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83534
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream switched archive format `tar.gz` -> `tar.xz`, that's probably why the bot didn't pick this up.

If you are reading this, it's possible you know something about libosinfo. In that case, please take a look at this PR that attempts to add NixOS to osinfo-db: https://gitlab.com/libosinfo/osinfo-db/-/merge_requests/107

cc @bjornfor @jtojnar @jonringer

###### Motivation for this change

* https://gitlab.com/libosinfo/libosinfo/-/blob/v1.7.1/NEWS#L4-23
* https://gitlab.com/libosinfo/osinfo-db-tools/-/blob/v1.7.0/NEWS#L1-4
* https://gitlab.com/libosinfo/osinfo-db/compare/v20200214...v20200325

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83534
base-commit: 3478f3e2d9715c48704f583f94d761fbc13cd3af
