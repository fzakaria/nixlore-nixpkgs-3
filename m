From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] clojure 1.10.1.492 -> 1.10.1.507 plus bugfix
Date: Tue, 11 Feb 2020 22:28:40 +0000
Message-ID: <79868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79868
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I've been tagged few times in last couple of days due to clojurescript/lumo build failing. I tracked the bug down to bootstrapping problems in clojure, or cache invalidation. After discussion about the problem on clojurian slack, it was identified as a bug https://clojure.atlassian.net/browse/TDEPS-150 in our case, this causes clojure to start to recalculate the classpath cache, despite a classpath being directly provided for.

###### Things done

1. I bumped the version
2. I added a bugfix via substituteInPlace which I intend to remove after it's fixed upstream
3. I added installCheckPhase for sanity, this installCheckPhase will fail without this fix, since it tries to connect with maven repositories.

@Mic92 

- [ x ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ x ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ x ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79868
base-commit: f77e057cda60a3f96a4010a698ff3be311bf18c6
