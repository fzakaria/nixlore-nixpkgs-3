From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add myself (turion) to the maintainers list for several packages
Date: Sun, 19 Apr 2020 11:18:06 +0000
Message-ID: <85548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85548
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following nh2's advice, I want to be more involved in nixpkgs,
and I'll start to review changes to programs that are important to me,
and that didn't have a long list of maintainers yet.

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Note: I got the feeling that `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` didn't do anything sensible. See the command line output:
```
$ nix-shell -p nixpkgs-review --run "nixpkgs-review wip"
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
Von https://github.com/NixOS/nixpkgs
 + b57929a4fa1...d4d6d26588d master     -> refs/nixpkgs-review/0  (Aktualisierung erzwungen)
$ git worktree add /home/turion/.cache/nixpkgs-review/rev-f253da42f8fe2bf2d955849d9b4fff54e1a0f0d1-dirty/nixpkgs d4d6d26588de50957d8723b219007b0b35f346d5
Bereite Arbeitsverzeichnis vor (losgelöster HEAD d4d6d26588d)
Aktualisiere Dateien: 100% (21510/21510), Fertig.
HEAD ist jetzt bei d4d6d26588d Merge pull request #85458 from rnhmjoj/mitmproxy
$ nix-env -f /home/turion/.cache/nixpkgs-review/rev-f253da42f8fe2bf2d955849d9b4fff54e1a0f0d1-dirty/nixpkgs -qaP --xml --out-path --show-trace
No diff detected, stopping review...
$ git worktree prune
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85548
base-commit: d4d6d26588de50957d8723b219007b0b35f346d5
