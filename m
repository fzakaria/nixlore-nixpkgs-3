From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/docker-containers: Rename to virtualisation.oci-containers.containers
Date: Fri, 24 Apr 2020 11:55:56 +0000
Message-ID: <85933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85933
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Using the `docker` daemon for the `docker-containers` never fit entirely in the NixOS model.
- There was no way to apply systemd limits to each container systemd service.
- It did not play nicely with systemd sandboxing features as the actual execution happens in the docker daemon context, not the systemd service.
- Setting users on the systemd service would have no real effect.

This PR implements a minimal set of changes to change the runtime. Any module improvements (like rootless declarative containers) we can make with `podman` should be left for a follow-up.

The potential downside is that users may be confused by the change when they run `docker ps` and the container is not showing up.

##### Discussion
After the discussion in this PR I have decided to change the scope of the PR: to only make the backend for this module configurable while not changing the default quite yet.
Both backends (`docker` & `podman`) have NixOS tests.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/85933
base-commit: 8295c150a3f2970de356f45dbfba73cdb29c32d6
