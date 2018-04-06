From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] [WIP] Refactor libprefixed packages to multioutput
Date: Fri, 06 Apr 2018 01:31:48 +0000
Message-ID: <38494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38494
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Say "farewell" to long-lived ad-hoc hack, when we had two derivations for one package -- one for library-only version, second one with server/utils built.

See #14693 for problem history and details.

Done (Minimum to be done)
  - [x] ffado (complete, moved to own PR #42294 )
  - [x] ffado (aka ffadoFull ---  `ffado-mixer` moved to own derivation, and included in PR above)
  - [x] jack2 (waiting jack1 and own RP)
  - [  ] jack
  - [  ] pulseaudio (Work-in-progress, I still have some plans to split tools and daemon to own outputs)
  - [x] heimdal (done, own PR #42295 )

Not sure about this two, my expertise can be not enough. If I fail to refactor them, I'll create separate issues
  - [  ] krb5

At least volunters for testing would be needed, I haven't any ffado compatible hardware, and can test stuff only  for "just executed and shows version". Also I can't check darwin build myself.

I am sure, that is a mass-rebuild, so eventually this PR will be altered to be against staging. One of reasons, why I open PR early -- is prevend duplications of work, and use `ofborg` to look how much stuff affected.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38494
base-commit: d307ab5ca3bff5609db8c942a40961278371bea4
