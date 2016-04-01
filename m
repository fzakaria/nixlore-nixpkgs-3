From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] gnome3.20: init at 3.20.0
Date: Fri, 01 Apr 2016 12:26:30 +0000
Message-ID: <14366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14366
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having fun trying to package Gnome 3.20.
- migrated from pull request: #14290
- issue: #14289

cc @lethalman @vcunat @jgillich 

---

To be done:
- [x] Aisleriot doesn't build ([upstream bug](https://bugzilla.gnome.org/show_bug.cgi?id=764305), but this is not blocking for us) : fixed by making a libcanberra version depending on `gtk+-3.20`
- [ ] Fix commits with `(todo)` in their message
- [x] Enable Google authentication in evolution-data-server (keep it disabled for now)
- [ ] Re-enable empathy (currently commented in both `all-packages.nix` and `gnome3_20/default.nix`)
- [ ] Take care of re-applying recent PR on gnome 3.18
  - [ ] #14573
  - [ ] #14702
  - [ ] #14707
  - [ ] ca717d0d654c11cc59622123251e79bb9ec7142d
- [ ] Make sure  the `nixos-rebuild` output depends on latest libraries:
  
  ``` bash
  $ nix-build nixos/tests/gnome3-gdm.nix
  $ nix-store -qR result
  ```
  - no gtk 3.18
  - no gnome 3.18
  - latest clutter

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14366
base-commit: ae1e12f72550b0fc01159a3493e7a56d99a668cb
