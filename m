From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] GIMP on Darwin (use Quartz)
Date: Wed, 23 Nov 2016 16:49:16 +0000
Message-ID: <20658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20658
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This adds some tricks to get GIMP to build on my Darwin machine.

GTK2 has a quartz backend that we haven't been using. I'm not sure why it's not being used but it should probably be enabled by default. While GIMP may work without GTK +quartz, I XQuartz is really annoying to use and not my preference.

For some reason PyGTK and GTK2 +quartz don't seem to work well. It's really confusing because it looks like at some point the MacPorts project had everything working well but the compiler seems to treat objc headers like they are c header. See https://trac.macports.org/ticket/37713.

Note: This does not produce an "Application" yet on Darwin. It should be possible but our GIMP release does not seem to produce the correct "gtk-mac-bundler" .bundle file (see the gimp/build/osx/gimp-2.8.bundle file).

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20658
base-commit: aa2ce20c593970397e8586289ab320fa9ed32a3f
