From: "krav" <krav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] gitlab: 11.2.3 -> 11.3.4, fix gitlab-ee
Date: Tue, 09 Oct 2018 08:03:57 +0000
Message-ID: <48096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48096
X-GitHub-Login: krav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There's been a [security release](https://about.gitlab.com/2018/10/05/critical-security-release-11-3-4/) of Gitlab.

Additionally the `Gemfile` diverged between the community and enterprise edition with 11.3.0, so this adds a separate ruby env fixing `gitlab-ee`. I've also removed a timestamp from `gitlab-workhorse` to make it deterministic.

The test seems to work, but times out on my computer while the pre-execution script is running. I see it's commented out in `nixos/release.nix`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48096
base-commit: 2f94acd9aeea0d0a128967fc0c2dc088983beb41
