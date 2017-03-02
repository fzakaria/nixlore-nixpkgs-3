From: "sorpaas" <sorpaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jenkins-job-builder: allow setting access tokens for reloading
Date: Thu, 02 Mar 2017 06:21:00 +0000
Message-ID: <23381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23381
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The current reload script in `jenkins-job-builder` doesn't work for a normal installation. Jenkins require user access token and CRUMB for POST to `/reload`. This pull request makes it only do the reload when an access token has been set.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23381
base-commit: 1fbcce4448a99b2cf909670b49834cdb74dfb156
