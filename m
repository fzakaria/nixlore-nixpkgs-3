From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] weechat: add FHS wrapper
Date: Sat, 02 Sep 2017 16:26:20 +0000
Message-ID: <28897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28897
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

In #28738 I added a derivation for a LUA script which makes it possible to connect to Matrix servers from WeeChat. @fpletz asked which approaches might be used to load this module into weechat itself.

I started building a simple FHS environment (which is needed unfortunately since the HOME dir of WeeChat will experience imperative changes during runtime) to make it possible use a user environment with WeeChat and a declarative configuration.

The following expression (which I used for testing purposes) generates a weechat executable with the `weechat-matrix-bridge` derivation:
``` nix
{ pkgs ? import <nixpkgs>{} }:
pkgs.weechat-wrapper.override {
  plugins = {
    "lua/autoload/matrix.lua" = pkgs.weechat-matrix-bridge;
  };
  homeDir = "$HOME/.weechat-test"; # any writable dir possible here :-)
}
```
The key in `plugins` describes the path inside WeeChat's home dir to the script, the value is the package of the plugin.
The script must be available in `${weechat-matrix-bridge}/share/<filename of the script to be loaded>` (see `weechat-matrix-bridge` and the code of the FHS wrapper for further reference).

__Note:__ this is a proposal, I'm not 100% about this FHS-based approach ATM and happy about discussion :)

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28897
base-commit: 48eb294837dfe8f7af855935c5fa7e7898d43442
