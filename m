From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lfe: 1.1.1 -> 1.2.1
Date: Wed, 23 Nov 2016 22:35:58 +0000
Message-ID: <20666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20666
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Depends on #20664.*

###### Motivation for this change

~~Update to 1.2.0, not 1.2.1, since it has issues wrt `clj-tests`. I'll need to chat with @rvirding and get that sorted.~~

Use `buildRebar3` instead of `mkDerivation`, obviating the need for `setup-hook.sh`.

Manually build [`proper`](https://hex.pm/packages/proper/1.1.1-beta) and patch `rebar.config` s.t. it doesn't try to fetch it manually.
N.B. I can't seem to figure out how to get the hermetic `rebar3` to play nice with `proper`, so this is a hack, but it suits our needs for running LFE tests.

Set `checkTarget = "travis"` so we can actually run the tests.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/20666
base-commit: ab9688a63adffc78ef38d45d7891a5be2459fbd5
