From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] security-wrapper: Don't remove the old paths yet as that can create migration pain
Date: Wed, 08 Mar 2017 15:01:06 +0000
Message-ID: <23641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23641
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
As reported in #19862, removing the old wrapper dirs was a bad idea (on me) because users may be using `sudo` to `nixos-rebuild switch` which will break afterwards unless the re-source; but it's not intuitive to do that.

Leaving the old paths doesn't hurt anything and on their next login, will use the new wrapper paths correctly. The next upgrade, **17.09**, can remove these paths from the system safely.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23641
base-commit: 763e21e982370f67c126f92a1113ea949db3b6e0
