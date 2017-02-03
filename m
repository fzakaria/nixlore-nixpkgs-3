From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] jsoncpp: update and drop old version
Date: Fri, 03 Feb 2017 14:04:00 +0000
Message-ID: <22404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22404
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/16600 jsoncpp 1.6.5 was moved to jsoncpp_1_6_5 and 1.7.x was set as default, but no package was changed to keep using 1.6.5, so I guess it's safe to remove it.
@artuuge, @ttuegel any objections?

I also updated it to 1.8.0, all deps seem to build just fine.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22404
base-commit: 9e299acf873285e30008588ac3e21cda12f865fb
