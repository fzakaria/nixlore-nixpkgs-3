From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/buildkite: add option to configure user, add nix-required packages to runtime, add test
Date: Sun, 19 Jan 2020 20:56:28 +0000
Message-ID: <78045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78045
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
```
commit 933ca9d8216447a82b3bfa60852341cef31b7ce0
Author: Florian Klink <flokli@flokli.de>
Date:   Mon Jan 20 10:28:47 2020 +0100

    nixos/buildkite: make privateSshKeyPath optional
    
    When only cloning public repos, or when the ssh key is provided by
    different means, we don't need to manage it here.

commit a208e6eb994b997542528371ffa483c7deda98fe
Author: Florian Klink <flokli@flokli.de>
Date:   Sun Jan 19 21:50:52 2020 +0100

    nixosTests.buildkite: add test

commit 70308a7daf3e1d555de42f7bb557caa4fdd8b542
Author: Florian Klink <flokli@flokli.de>
Date:   Sun Jan 19 21:49:19 2020 +0100

    nixos/buildkite-agent: add gnutar, gzip and git to runtimePackages
    
    These are required for nix to do builtins.fetchTarball and
    builtins.fetchGit, so most likely we want them to be around.

commit 7838f0082491e1835221419b3adba0467a4446ce
Author: Florian Klink <flokli@flokli.de>
Date:   Sun Jan 19 21:48:59 2020 +0100

    nixos/buildkite: stop using deprecated option

commit 8c6b1c3eaaa8b555bddaced3ab6f02695bef1541
Author: Florian Klink <flokli@flokli.de>
Date:   Sun Jan 19 21:19:35 2020 +0100

    nixos/buildkite-agent: add "user" option
    
    This allows buildkite-agent to run as another user.
    
    It'll still run builds from /var/lib/buildkite-agent and setup things in
    there.
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78045
base-commit: c82e1c666faa59e1a081d5786e5f92da2230995f
