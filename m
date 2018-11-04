From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gst_all_1: make extensible
Date: Sun, 04 Nov 2018 03:21:32 +0000
Message-ID: <49723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49723
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was previously difficult to override a single gstreamer package and cause it to be used by other gstreamer packages. This PR converts `gst_all_1` to an extensible attrset, which fixes this problem. I'm not sure that this is perfect implementation, I just based it off other examples I found in nixpkgs.

It is now possible to override a gstreamer package using something like this:
```
gst_all_1.extend (self: super: {
  gst-plugins-bad = (super.gst-plugins-bad.overrideAttrs (old: rec {
    buildInputs = old.buildInputs ++ [ self.rtmpdump ];
  }));
});
```
This PR only directly causes one rebuild, because `gst-validate` used to have gstreamer 0.10 passed as a dependency, which was inherited from the top level package set, rather than from `gst_all_1`.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49723
base-commit: b90bc0b2e3343e5c609163e3ae8c185dfc8ff1c7
