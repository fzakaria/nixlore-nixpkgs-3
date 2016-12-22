From: "KentJames" <KentJames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] gnuchess and xboard on Darwin
Date: Thu, 22 Dec 2016 15:39:41 +0000
Message-ID: <21361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21361
X-GitHub-Login: KentJames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Don't know why but gnuchess and xboard are marked as linux only. They compile and run perfectly fine on macOS however. Someone changed xboard from unix to linux recently, also cutting that off for darwin. 

I've tested both on macOS and CentOS and they work fine. 

Next time someone updates the package version they need to keep it as unix.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x ] macOS
   - [ ] Linux
- [x ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21361
base-commit: 6ed4339e8f9a0b806ca26924073dabc13ae5c2ec
