From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wkhtmltopdf: fix openssl bug (#15443)
Date: Mon, 20 Jun 2016 21:16:14 +0000
Message-ID: <16373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16373
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes issue where wkhtmltopdf can't render a pdf from an https url. This is already fixed on master, this PR is for those who are running into this issue on 16.03.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

(cherry picked from commit cac460f6c4c95b7fa678373e6b4088c48f0b2a91)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16373
base-commit: ea170eddd55b60491d2fd7ea2493a3bc8bf2b0aa
