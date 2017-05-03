From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virtmanager: disable openstack support by default
Date: Wed, 03 May 2017 12:57:30 +0000
Message-ID: <25481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25481
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

os-testr was marked as broken [1] because of a pbr bump [2].
virtmanager depends indirectly on os-testr, however, both dependencies
using os-testr are optional. Therefore, we disable them by default to
maintain a working virtmanager.

[1] 52b1995250c5dd7443c69818d469ef7db0299ffd

[2] 6eac5fd13e19503f9fc57f4db7b9796f833a88d4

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @volth @qknight @offlinehacker @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25481
base-commit: 5e5d16f425397fd7cb1b42256a0dc25e76e1b4bc
