From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nginx: Verify that configuration is syntactically correct
Date: Sat, 23 Jul 2016 16:38:41 +0000
Message-ID: <17208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17208
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Making mistakes on a daily basis to the nginx config, I've made my website fall way too often due to a missing semicolon. With this change, the configFile writeText will fail if nginx -t doesn't report "syntax is ok". Note that `nginx -t` also checks if the files referenced in the config exists. However, I had to disable those checks since the user running the build (nixbld) doesn't necessarely have access to the files used by nginx (root for the master process).

If there is a way to run the checks under the correct user, that'd be even better. I haven't found a way to do that though.
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17208
base-commit: a7e50112c68ce7c81fde1d1a7d97272741f73d0d
