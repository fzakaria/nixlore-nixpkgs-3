From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/docker-containers: daemonize docker run and handle restarts by docker
Date: Sat, 11 Jan 2020 00:00:19 +0000
Message-ID: <77479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77479
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I've had several issues with existing implementation and made some changes that was working for me for over two weeks without any problems. So this is what i've done:
Issue with logs - was: either proper logging to ```journald``` or working ```docker logs```, now: both working properly.
Issue with redundant ```docker run``` in process list - fixed.
~~Issue with containers names - was: ```docker-${name}.service```, now: ```docker-${name}```~~ this is fixed by https://github.com/NixOS/nixpkgs/pull/78366
Issue with docker tools like [watchtower](https://github.com/containrrr/watchtower) - was: updating container would leave service in inconsistent state, now: service would stay up as it should be.

Also ported test to python because why not (https://github.com/NixOS/nixpkgs/issues/72828).

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @Atemu @benley

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77479
base-commit: c0609be0a24a6b648e0f544b86985d5d21580462
