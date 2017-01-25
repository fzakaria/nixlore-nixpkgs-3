From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] WIP: Add support for building Swift packages with deps
Date: Wed, 25 Jan 2017 16:39:13 +0000
Message-ID: <22138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22138
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This makes it easy to write Nix expressions for Swift packages.

Introduces new fetcher (based on the rust fetcher, thank you!) that grabs the package's dependencies
and constructs a build environment with reproducible contents.

The example Swift project is added to demonstrate/test this functionality.

Requires Swift (#22098), which this builds on top of.

###### Things done

- [x] Tested using sandboxing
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

* swift-package-manager puts dependencies in directories suffixed with an unstable hash, which [upstream acknowledges as a not ideal](https://github.com/apple/swift-package-manager/blob/7f151e10d66acc069f2e24c86d696cfc1f107ec2/Sources/SourceControl/Repository.swift#L28) and is likely easy to fix moving forward.
* This relies on some implementation details of the swift build layout, which AFAIK may change although I don't suspect it happens often.  Perhaps we could/should work with upstream to add some functionality to `swift-package-manager` to facilitate this process? It'd be a much better place for manipulating package information and the on-disk build environment.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22138
base-commit: 29667f639c8f88b736e8607f36eb713f8b26b6e9
