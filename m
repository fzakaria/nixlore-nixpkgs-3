From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] discord: 0.0.11 -> 0.0.13, PaX fix.
Date: Thu, 05 Jan 2017 22:21:38 +0000
Message-ID: <21693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21693
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update to latest (application apparently refuses to run if not on latest!),
paxmark to allow RWX mapping required for execution.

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
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

grsec warning:
```
... denied RWX mmap of <anonymous mapping> by /nix/store/sil4wixsg8cig38xbnd0yr82kkpjp41d-discord-0.0.11/DiscordCanary[DiscordCanary:63121]
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21693
base-commit: 8d029efdfde39dae8456fe20e25c77ac80ba53ce
