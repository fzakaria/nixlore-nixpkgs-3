From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hfsutils: init at 3.2.6-14
Date: Fri, 17 Jan 2020 05:10:07 +0000
Message-ID: <77866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77866
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

HFS utilities.

* init at 3.2.6-14.  "-14" is debian patchset used.
* touch timestamp files to avoid autoconf
  after patches, which is good because that fails.
  (patches fix the generated files too so all good)
* hfsutils: fix installation commands, fix build

These are especially useful as hfsprogs long since
stopped supporting HFS (as did Apple).

(ours still do, only because they're so very very ancient ;)).

I tackle updating those in 88bf051a78dd774370fade57dbb268633861a34f
(and likely a PR coming shortly after this) but I'm not entirely sure
it's worth upgrading those or not.

But will probably PR it for visibility and in case that does seem
like a good idea to anyone :).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
  - Superficially they appear okay :).
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77866
base-commit: 39700a65ef75e473f46270e07238cabff0462631
