From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] teamspeak-server package & module maintenance
Date: Thu, 12 May 2016 06:12:17 +0000
Message-ID: <15403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15403
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
- First commit updates the `teamspeak-server` package and makes the `tsdnsserver` binary available in its output. I might later submit a NixOS module for TSDNS, as it looks like I'd have to use it to avoid a long-standing race condition in the client's DNS SRV resolution algorithm.
- Second commit is some housekeeping on the NixOS module, should be essentially transparent to any users.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15403
base-commit: 25e3c091a07374f49ff74d0a69a4515715bff43b
