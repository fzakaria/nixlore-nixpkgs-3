From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Initial home contents
Date: Mon, 11 Jun 2018 19:33:35 +0000
Message-ID: <41858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41858
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See #33586. This change will allow setting the files that should reside inside newly created home directories. This is similar to `/etc/skel` in other distros.

This is especially useful for cases where users need predefined `.config` that should not affect other users.

The following NixOS configuration is now possible:

```
      users.users.testuser = {
        isNormalUser = true;
        initialHomeContents = pkgs.runCommand "homecontent" {} ''
          mkdir -p $out/.config/openbox
          cp ${openboxConfig} $out/.config/openbox/rc.xml
        '';
      };
```

Let me know whether this is the right approach. An alternative I've been thinking of was using a similar scheme as `etc` uses, where each content (and its target in home) can be defined as a structure, instead of defining a directory where the contents is copied from.

Let me know what you think!

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41858
base-commit: d1a2853933b49f3798c35b7cf8382bb788ee0320
