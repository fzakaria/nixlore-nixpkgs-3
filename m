From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] NUnit3, openra and dependencies update
Date: Sun, 08 May 2016 20:42:30 +0000
Message-ID: <15308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15308
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

[NUnit 3 is incompatible with NUnit 2 ](https://www.nuget.org/packages/NUnit/3.0.1), but openra wants 3, so I added a separated NUnit 2 and NUnit3. NUnit = NUnit2, but I don't know if that's the right place to leave the link.

Technically, the tests don't even run right now (they fail, will try to work on it later), so it's probably ok to remove it.

Edit: now there are tests, so having the correct nunit is probably better.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15308
base-commit: 6054c9f217a8db8219d5a63bcb2c275bc13962f0
