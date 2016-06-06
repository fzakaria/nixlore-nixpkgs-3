From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] systemd: Set KillUserProcesses=no in logind.conf
Date: Mon, 06 Jun 2016 10:56:32 +0000
Message-ID: <16021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16021
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

systemd 230 adds the behavior that all user processes are automatically killed on logout, and expects users to jump through hoops to opt out. Previously, you had to explicitly opt in to this behavior by running your software as a systemd user unit.

There's been a lot of discussion at https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=825394 already, so I see no reason to rehash every little bit of this, but suffice to say that this new default is obnoxious in the extreme. NixOS is, additionally, even more of a server OS than Debian. Pretty much everyone will run into this.

Therefore turning it off.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16021
base-commit: ab5a5f760fcc1e80331e5a8d84dcff21c0e37662
