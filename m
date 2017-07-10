From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] xst: init at 0.7.1
Date: Mon, 10 Jul 2017 18:28:05 +0000
Message-ID: <27289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27289
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[xst](https://github.com/neeasade/xst) is a fork of [st](http://st.suckless.org/).

st is a "simple terminal" emulator which requires editing the source code and rebuilding for changing it's configuration (much like other suckless software).

xst however can load configuration options from `Xresources`, and also live-reload them too. I feel as though this warrants packaging it. It also has some useful [st-patches](http://st.suckless.org/patches/) bundled by default. FWIW relatively speaking, given that it's a fork of suckless software, it's quite popular too with 100+ github stars.

I put the `xst.nix` under `pkgs/applications/misc/st/` instead of creating an `xst` directory because the binary for xst is still `st`.  But I can put it in it's own `xst` directory if that's preferred? Does NixOS/Nix prevent installing two packages with the same binary name in the same profile? Or should there be a comment warning about this somewhere?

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
GitHub: https://github.com/NixOS/nixpkgs/pull/27289
base-commit: 2c1097a83b2a689bf2f58f2c9d24a47441460750
