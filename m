From: "wlhlm" <wlhlm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add option to grant additional capabilities to containers
Date: Wed, 21 Sep 2016 20:25:18 +0000
Message-ID: <18823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18823
X-GitHub-Login: wlhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds and option `additionalCapabilities` to allow to grant additional capabilities to a container.
###### Motivation for this change

This helps with running programs such as OpenVPN or tinc that setup tunnel interfaces and thus require `CAP_NET_ADMIN`, to run inside a container.

See #18708 for more detail.

/cc @Mic92 
###### Things done
- [x] Tested using `nixos-rebuild test`
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18823
base-commit: cdec20ac58325af1f606a59413d5a31fc839c8d4
