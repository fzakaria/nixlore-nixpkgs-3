From: "sigma" <sigma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] go: 1.8 -> 1.8.1
Date: Sat, 06 May 2017 21:47:24 +0000
Message-ID: <25568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25568
X-GitHub-Login: sigma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

1.8.1 fixes some issues with MacOS Sierra (https://github.com/golang/go/issues/19734)
as part of this, a fix for https://github.com/golang/go/issues/19772 is bringing to light a bug in the way we invoke `dsymutil`, which happens to be a stub in darwin `cctools` (during the build), and generally `/usr/bin/dsymutil` at runtime.
I'm not entirely sure of the correctness of the fix though, so feedback highly welcome !

I ran `nox-review` on both MacOS and NixOS, and some compilations failed (like `gcsfuse` and `qsyncthingtray` on NixOS, `consul`, `heroku` and `cadvisor` on MacOS) but as far as I can tell are already failing in master.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25568
base-commit: 63f49211371c536c9e999bc78ce3b1a71933b6d0
