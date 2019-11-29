From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libfprint: 1.0 -> 1.90
Date: Fri, 29 Nov 2019 17:51:40 +0000
Message-ID: <74656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74656
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A [huge rewrite of libfprint](https://gitlab.freedesktop.org/libfprint/libfprint/merge_requests/63) (fingerprint reader library) has been merged and [released recently](https://gitlab.freedesktop.org/libfprint/libfprint/-/releases). It adds supports for USB connected fingerprint readers. (Which will add support for latest ThinkPad laptops).

I've splitted the `thinkpad` fork package from the main one because the dependencies and version numbers are not matching anymore. If that's an issue I can remerge them together.

DISCLAIMER : I haven't been able to test the package update yet, Lenovo has removed the firmware upgrade related to the model I'm using right now (it was causing issues, they are going to make it available again in the next days), and since this package is hardware dependant for testing, if someone with updated hardware (or previously working hardware) can test it, it would be great.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74656
base-commit: e42036ee0e77ba7c5cfae572aefa768c06623c64
