From: "pstch" <pstch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/haproxy: add reloading support, use upstream service hardening
Date: Wed, 20 May 2020 13:51:01 +0000
Message-ID: <88434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88434
X-GitHub-Login: pstch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The current systemd service for haproxy doesn't support reloading. Reloading is useful for haproxy as it allows changing the configuration or updating the SSL certificates without losing the reverse proxy state (open connections, backend status, etc), and without missing requests during the restart time. Additionally, upstream recommends several configuration changes to the systemd service, mostly related to hardening, that are not used in the current systemd service.

###### Things done

 - Update the systemd service using the [example provided by upstream](https://github.com/haproxy/haproxy/blob/master/contrib/systemd/haproxy.service.in)
   + Enable `reloadIfChanged` by default
   + Store PID file in `/run/haproxy/haproxy.pid`
   + Add `ExecReload` commands for seamless reloading
   + Consider `143` as a success exit code
   + Change `Restart` to `always`
   + Add hardening options (`NoNewPrivileges`,`Protect*` and `SystemCallFilter`)
 - Add new tests for the reload feature
   + Check that `systemctl reload haproxy` succeeds
   + Check that no HTTP requests are lost during reloading
- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Possible improvements/changes

 - Changing back `Restart` to `on-failure`, to preserve existing semantics
 - Not enabling `reloadIfChanged` by default, to preserve existing semantics
 - The reload test may be a bit fragile currently, I can try to improve it if needed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88434
base-commit: 4cd605f3ca0dffe481e9aad8984d8cd2f62456d1
