From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/buildkite-agent: set StateDirectory=buildkite-agent, extend vm test
Date: Mon, 20 Jan 2020 23:01:21 +0000
Message-ID: <78140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78140
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We run buildkite from inside /var/lib/buildkite-agent, and do some setup
at runtime (as we need to assemble the config file containing secrets at
runtime).

We did rely on rely on users.users."buildkite-agent".createHome to set
up that directory.

However, when configuring another user to run buildkite as
(by services.buildkite-agent.user), this directory doesn't exist
automatically.

Let's not require the user to set it up, instead just use
`StateDirectory=buildkite-agent` unconditionally to create it.

Also, extend the VM test to create a second runner, running as a different user, and having no ssh key configured.

###### Motivation for this change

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
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78140
base-commit: ce674e534bb003206930e2fed218a00e264d1fb5
