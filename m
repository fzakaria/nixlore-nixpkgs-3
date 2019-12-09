From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vaapiIntel: unstable-20190211 -> 2.4.0
Date: Mon, 09 Dec 2019 06:43:44 +0000
Message-ID: <75342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75342
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
After 10+ months, Intel cut a new release of `intel-vaapi-driver` so we can get back to a stable release in nixpkgs.

See: https://github.com/intel/intel-vaapi-driver/issues/449

BTW: Why are this and other related packaged named so weirdly? `vaapiIntel` vs `intel-vaapi-driver`? I'm more accustomed to seeing package names in nixpkgs follow their upstream package names?

NOTE: As much as I want to trust Intel, I haven't tested this myself so I can't vouch for this yet. I'll move this out of Draft when I get a chance to test it.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75342
base-commit: c52661542cd01f284599c199fcf457db2bd8afae
