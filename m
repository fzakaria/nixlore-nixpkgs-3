From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fish: 2.2.0 -> 2.3.0
Date: Sat, 21 May 2016 16:47:59 +0000
Message-ID: <15596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15596
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
##### Things to do
- [ ] **Run tests**. Fish seems to work as a login shell however there may still be something to be patched. Are there tests to run to make sure everything is fine?
- [x] **Fix warnings** at startup. The PATH is populated with non existing directories and fish is complaining:
  ![21-05-2016 18 12 19](https://cloud.githubusercontent.com/assets/2817565/15449622/fd51c8b8-1f82-11e6-93da-0621f671be11.png)
  PATH is being set here `config.system.build.setEnvironment`. Why are all these variable here in the first place? kde4, gtk, qt, firefox, infinality are not installed.
##### Notes

I removed `shellAliases` because `status` is a fish builtin command and replacing it with a custom definition is really a bad idea. Also previously `start=systemctl start` broke one of my script (zsh) and it took me a while to figure that out. In my opinion these aliases should be an example, not a default value.
EDIT: I submitted another PR #15598 to fix the issue. Fish will build but it won't work properly until the other changes are merged.

I also removed old patches that are not needed anymore.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15596
base-commit: c6b3aca4e277c7ab6d1cdd3f07038a22ac27b06a
