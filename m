From: "rtreffer" <rtreffer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prometheus-bind-exporter: init at 20161221
Date: Sat, 18 Feb 2017 12:38:29 +0000
Message-ID: <22939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22939
X-GitHub-Login: rtreffer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This exporter provides many bind9 metrics for prometheus.

###### Motivation for this change

bind_exporter is not available in NixOS :-)
Package is packaged in the same way as e.g. node_exporter, but with a hash instead of a tag (bind_exporter has only a repo and no real versioning yet)

###### Things done

Tested with `nix-build -A nixpkgs.tarball nixos/release-combined.nix`

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`): *installed it to my .nix profile*
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22939
base-commit: c4c23f36caf91261ee316d763890a4684ef22771
