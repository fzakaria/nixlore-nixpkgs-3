From: "agile" <agile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/forgejo-runner: allow a static user/group and state directory instead of hardcoded DynamicUser
Date: Sun, 20 Dec 2026 15:59:29 +0000
Message-ID: <605104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605104
X-GitHub-Login: agile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new `services.forgejo-runner` module (initially added in #529621) hardcodes its service identity and state layout in `nixos/modules/services/continuous-integration/forgejo-runner.nix`:

- `serviceConfig.DynamicUser = true;`
- `StateDirectory = "forgejo-runner/${name}";`
- `WorkingDirectory = "/var/lib/forgejo-runner/${name}";`
- `environment.HOME = "/var/lib/forgejo-runner/${name}";`

and exposes no way to choose a static `user`/`group`, override `DynamicUser`, or set the state directory.

That blocks migrating a runner whose jobs depend on a stable Unix identity:

- `security.sudo.extraRules` keyed to the static username (the runner pins Nix store GC roots and dispatches root-owned helper scripts via sudo);
- files/directories owned by that user (`/run/attic/push-token` at 0400, node_exporter textfile dir, security-scan report dirs, sops secret);
- boot-time `tmpfiles`/sops/timer chowns that cannot target an ephemeral DynamicUser that only exists while the service runs.

With `DynamicUser = true`, sudoers cannot match the ephemeral name, and activation-time ownership cannot be assigned reliably.

Could the per-instance submodule gain options for `user`/`group` and a state directory (or `dynamicUser = false` / `stateDirectory`), keeping today's DynamicUser behaviour as the default? `hostPackages` already covers the PATH side.

Context: migrating a host runner that uses a fixed `forgejo-actions-runner` user for the above; the module is otherwise at parity for labels, capacity/timeouts, cache, host mode and token-from-file (`secrets.*.token_url`).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/605104
