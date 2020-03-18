From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] tailscale: init at 0.97-0 [backport 19.09]
Date: Wed, 18 Mar 2020 07:48:18 +0000
Message-ID: <82831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82831
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Tailscale is a new package+nixos module, merged recently in master. I would like to backport it to 19.09, selfishly so that I can install Tailscale on my NixOS servers.

It's not clear if this is okay or not. I backported the pppd module I created into 19.09 late last year, and back then the reasoning was: it's a "leaf" config, so it only risks breaking something if you explicitly decide to enable it. Therefore the risk was low to other 19.09 users.

I think the same reasoning applies here: the tailscale package is a "leaf" package that creates binaries (not libs), and the nixos module does nothing unless you explicitly opt-in. So, this should be completely safe to backport.

The only policy I could find was in the NixOS manual, where it says RMs decide what bugs & features should be backported. So, @disassembler and @lheckemann, I think this is your decision.

There are 4 commits in this PR: 3 cherrypicks, and 1 19.09-only change.
 1. Cherrypick https://github.com/NixOS/nixpkgs/commit/c5733e7a0933b62144e17947176ebd2e871b4616 to fix `buildGo113Module` (otherwise it can't build anything)
 2. Cherrypick https://github.com/NixOS/nixpkgs/commit/6e055c9f4a3734e1d1b8e9f55be68e6743bf59d3 (tailscale pkg+module init)
 3. Cherrypick https://github.com/NixOS/nixpkgs/commit/1e593070cdd8953f2c4f661535684d7aa8783441 (pkg version bump to fix a severe bug)
 4. Change the pkg to use `buildGo113Module` instead of `buildGoModule`, because 19.09 defaults to Go 1.12 and Tailscale requires >=1.13.

Of note: even though `buildGo113Module` exists in 19.09, this would be the 1st and only package that uses it in 19.09 (that's why it was broken without anyone noticing).

So, um, there. That's all the information on this change. Hopefully that helps you decide if this is acceptable to backport or not. I would like to document some general guidelines for this for future maintainers (because nobody was sure if this is okay or not), so I anxiously await your feedback :)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82831
base-commit: 216cd6c5a30af9018d59556f549af9e1c50bdb0a
