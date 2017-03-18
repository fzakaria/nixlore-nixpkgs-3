From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP: firefox: enable pulseaudio by default in wrapper
Date: Sat, 18 Mar 2017 15:47:32 +0000
Message-ID: <24012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24012
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Firefox 52.0 removed the alsa backend, so without pulseaudio in LD_LIBRARY_PATH you get no audio.

WIP because:

* How does this affect other uses of the wrapper (I only tested firefox 52)?

* Is the predicate correct?
`config.pulseaudio or true` is what's used for pulse support in chromium.  Wine uses `config.pulseaudio or stdenv.isLinux`.

* Should we just enable the ALSA backend instead?
See #23989 

* Should we require the user to set `config.pulseaudio`?
Most other packages don't seem to require this.  Especially ones without alsa support.

* Should we add a `pulseSupport` parameter like in chromium and opt in/out where appropriate?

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24012
base-commit: 06527e8217c6273f761e701d909d81f11e2415e1
