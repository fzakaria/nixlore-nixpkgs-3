From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [RFC] nixos-version: Add lsb_release compatibility
Date: Sat, 25 Feb 2017 15:16:10 +0000
Message-ID: <23175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23175
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See the discussion at #22729.

BUGS/TODOS:
- [ ] Update the man page
  - The current man page states that --hash or --revision shows the *full SHA1 hash of the Git commit* (~that changed~ (only if build from a git checkout), now it's the abbreviated commit hash)
- [x] The default is to print the following message: "No LSB modules are available." which is probably not desirable (changing the default to "nixos-version -r -s" would probably make sense, even tho it breaks full lsb_release compatibility).
  - **solved**: `lsb_release` and `nixos-version` now both keep their default output
- [ ] Rename or alias nixos-version to lsb_relase (#22729)
- [x] nixos-version currently doesn't support parameters like "-rs" (only "-r -s" - I consider that a bug)
  - **solved**: via [enhanced getopt](https://stackoverflow.com/a/29754866/2732828) (or something else if someone has a better idea :)
- [x] Verify `lsb_release` compatibility (I tried to stick to the [specification](http://refspecs.linuxfoundation.org/LSB_5.0.0/LSB-Core-generic/LSB-Core-generic/lsbrelease.html) and the `lsb_release` binary from Debian (wheezy)).
- Make sure this doesn't beak too much (fix all references in nixpkgs, add something to the release notes for 17.9, nix-dev notice(?), etc.)

The script is based on [this](https://gist.github.com/skx/1f9e5240856c5976193a) great public-domain Gist from @skx (thanks :smile: - I hope it's ok that I mention you).

cc #22729 @grahamc @davidak @edolstra @eduarrrd 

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23175
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
