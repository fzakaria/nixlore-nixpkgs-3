From: "kevinmarsh" <kevinmarsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pdfkit: init at 0.5.0
Date: Thu, 02 Jun 2016 12:49:54 +0000
Message-ID: <15927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15927
X-GitHub-Login: kevinmarsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So pdfkit is at [version 0.5.0 on PyPi](https://pypi.python.org/pypi/pdfkit/), however when I tried setting it up to download via the mirror (`mirror://pypi/...`) syntax:
- https://pypi.io/packages/source/p/pdfkit/pdfkit-0.5.0.tar.gz fails (redirects to a 404)
- https://pypi.io/packages/source/p/pdfkit/pdfkit-0.4.0.tar.gz succeeds

So I can either keep it at 0.4.0, make it fetch from github (but the repo doesn't have any tags for releases) or if anyone has any insight into why 0.5.0 is failing on that PyPi mirror but 0.4.0 is working please let me know.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15927
base-commit: 7c19b395ebb8e41d814c64970c3b70ef6377a55b
