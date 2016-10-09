From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cmake: Enable parallel build during bootstrap phase.
Date: Sun, 09 Oct 2016 21:50:03 +0000
Message-ID: <19406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19406
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The bootstrap phase of cmake takes much less time when built in parallel,
but we weren't previously using it because it requires a flag given to 'configure'
which is not how build parallelism is normally enabled.

(configure is really a wrapper for the bootstrap script)

With this change, cmake's overall build time goes from 185s to 81s on my machine.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
- Convert cmake 2.8's configureFlags to array
- Set --parallel flag in preConfigure so NIX_BUILD_CORES is expanded.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19406
base-commit: cd99ddfbce6dd9d8dd55efb7f38eb4cc3cac630f
