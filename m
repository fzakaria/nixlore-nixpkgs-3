From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP: packettracer: init at 7.1.1
Date: Sun, 01 Apr 2018 18:04:58 +0000
Message-ID: <38305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38305
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
**Not ready for merge!** Some quirks to figure out first.

This commit adds build files for Cisco's Packet Tracer.

This builds and runs when declared in an overlay (via `~/.config/nixpkgs/overlays/`), but when installed from this nixpkgs fork does not link against `libQt5{Multimedia,PrintSupport,Svg,Widgets,Gui,Network,Xml,Core}.so.5` , which can all be found in `qt56.full` according to `nix-locate`. I request some help with this.

Other than that, the `bin/meta` binary depends on `lib{icui18n,icuuc}.co.52`, neither of which can be found by `nix-locate`. Should they perhaps be replaced with the libraries from icu59?

Some files fails to extract from the tarball, but these are but saves; they are not required to run the program.

Lastly, the program will complain and not use the `extensions/upnp/upnp` binary if patched. I suspect it's checked against some hash behind the scenes. (Not that the unpatched binary can be used anyway..) Any case, the program appears to function without it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38305
base-commit: 7513208cd33e87eb1d66e4663232a3242e6818dd
