From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] scons: Switch to Python 3
Date: Wed, 18 Dec 2019 15:23:45 +0000
Message-ID: <75877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75877
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This should be merged after #75875 and~~ many build failures have to be resolved first.

### Build logs

Results from `nix-review`: [Gist](https://gist.github.com/primeos/170da8f86041023474736f14ba78d850) (incomplete).

Old logs:
- 2019-12-18: [Gist](https://gist.github.com/primeos/2e2037ef087e5acbcbc69872d99bf259)

### Current status

Done (:heavy_check_mark:):
- bombono: `@symphorien` (https://github.com/NixOS/nixpkgs/pull/75877/commits/a33e63b90142d111b8f0c6134de4e0cc66dfc446)
- fceux: `@scubed2` (https://github.com/NixOS/nixpkgs/pull/78943 ~~no meta.maintainers~~)
- mypaint: `@cillianderoiste @jtojnar` (https://github.com/NixOS/nixpkgs/pull/54677)
- dxx-rebirth: `@peterhoeg`

WIP (:hourglass_flowing_sand:):
- gringo: `@hakuch` (no longer required for `opam` -> probably safe to mark it as broken and remove it if no-one want's to maintain it)
- nsis: `@pedropombeiro` (https://github.com/NixOS/nixpkgs/pull/79083, version 3.05 should support Python 3 but additional changes are required ([debug](https://github.com/kichik/nsis/blob/9ee3275cc54bf3da7f93a3cefd1744f1b58ff91c/SConstruct#L388)))

Unresolved (:negative_squared_cross_mark:):
- [x] btanks: `@viric` (no meta.maintainers)
- [x] globulation2 (glob2): `@7c6f434c`
- [x] gpsd: `@bjornfor @rasendubi`
- [x] jackmix: `@kampfschlaefer`
- [x] lprof: `@marcweber`
- [x] mongodb: `@bluescreen303 @offlinehacker @cstrahan`
- [x] rhvoice: `@berce`
- [x] serf: `@orivej @7c6f434c`
- [x] swift-im: `@orivej`
- [x] tdm: `@cizra`
- [x] vdrift: `@viric`
- [x] xboxdrv: `@fuuzetsu` (no meta)
- [x] ffado: `@cillianderoiste` (`AttributeError: module 'posixpath' has no attribute 'walk'`)
- [x] toluapp: `@vrthra` (`AttributeError: '_io.TextIOWrapper' object has no attribute 'xreadlines'`)

Marked as broken:
- mesos: `@cstrahan @offlinehacker`
- pingus: `@7c6f434c`
- swiften: `@twey`

Unrelated:
- mixxx
- descent12

### Proposed resolution

CC the maintainers of all packages that fail due to Python 3.x and ask them if they could have a look. I.e.:
- Check if a new version is available that supports Python 3
- Check if an upstream PR/issue already exits
  - If there is a stale PR/issue it would probably make sense to add a comment
- Optional: Check if a trivial patch can be written to support Python 3
- Open an upstream issue (https://pythonclock.org/)

TODO: If it's not possible to support Python 3 the packages should override scons to use Python 2.7.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75877
base-commit: d97756ed604123abd9d8239406994e43ce2f7c35
