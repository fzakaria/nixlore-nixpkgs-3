From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mpd_clientlib, ncmpc: fix on Darwin
Date: Wed, 31 Jan 2018 07:54:42 +0000
Message-ID: <34445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34445
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

On Darwin, the dynamic library is broken, which make software linked to this library unusable (`mpd`, `ncmpcpp`, etc.):
```
$ nix-build -A mpd_clientlib && otool -L result/lib/libmpdclient.2.dylib
/nix/store/if3cvcqqxv22pgjyk3fk3a95v6gdwv4c-libmpdclient-2.13
result/lib/libmpdclient.2.dylib:
	@rpath/libmpdclient.2.dylib (compatibility version 0.0.0, current version 0.0.0)

$ nix-build -A mpd && ./result/bin/mpd
/nix/store/qlz1pcyf5k4qlwh8jc8rnvv025v3jjny-mpd-0.20.15
dyld: Library not loaded: @rpath/libmpdclient.2.dylib
  Referenced from: …/./result/bin/mpd
  Reason: image not found
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34445
base-commit: fefa9ef756298e6863ece2e93bd057124b78452f
