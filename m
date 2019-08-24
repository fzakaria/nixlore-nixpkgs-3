From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rmilter: remove deprecated package (and module)
Date: Sat, 24 Aug 2019 14:39:49 +0000
Message-ID: <67391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67391
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Remove deprecated package -- rmilter.

Related nixos module was deprecated 1 year ago, and now it finally farewell.
(reminding context -- rspamd now have built-in milter proxy, and don't need external milter service anymore).

I tested, that whole system builds with module and package removed.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67391
base-commit: 93e40b2ab8d3038e7b7cedc7d11dd6921de7e4f0
