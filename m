From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plex service: fix binaries in new RPM
Date: Thu, 03 Nov 2016 21:14:17 +0000
Message-ID: <20137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20137
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change


###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] OS X
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

When running plex 1.1.4 (plex pass) on NixOS 16.09 there are additional binaries that need to be patched for Plex to run.

This works for 1.1.4 but I'm wondering what a better solution would be for older bundle without the need for this patch? Maybe we need to loop over anything called 'Plex *' and attempt to patch it?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20137
base-commit: 6c2324311e109efbc538e48ff5148b4c1c250bc3
