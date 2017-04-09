From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: use pkgsi686Linux for pkgs_i686
Date: Sun, 09 Apr 2017 16:42:58 +0000
Message-ID: <24772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24772
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I found that my packageOverrides for e.g. mesa_drivers weren't being respected in pkgs_i686, so my override was having an effect in `/run/opengl-drivers/` but not `/run/opengl-drivers32/`.

This is what I came up with, but it's a pretty fundamental change, and I'm not totally sure of the consequences.  It does seem to behave more intuitively though.  Presumably overlays would be affected in a similar way.

Thoughts?

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24772
base-commit: e662e035f9ed4d125c7534bc65e01fc73a0b0f62
