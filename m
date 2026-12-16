From: "mcnesium" <mcnesium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/pangolin: gerbil's Upholds= restarts traefik.service from the old unit mid-switch, so the new unit never starts
Date: Wed, 16 Dec 2026 19:12:44 +0000
Message-ID: <603354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603354
X-GitHub-Login: mcnesium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

The pangolin module [configures gerbil with `upholds = [ "traefik.service" ]`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/pangolin.nix#L358), so while gerbil is active, systemd restarts traefik.service the moment it stops.

A `nixos-rebuild switch` that changes traefik.service (but not gerbil.service) stops it, then activates the new configuration, then daemon-reloads, then starts the new unit. `upholds` fires between the stop and the daemon-reload and restarts traefik from the still-loaded OLD unit, so:

- the newly deployed traefik unit never starts,
- the switch's final "starting the following units: traefik.service" is a no-op (already active),
- traefik keeps running the previous generation until manually restarted.

This hits any switch that changes only traefik.service: a traefik-only version bump (e.g. 3.7.16 → 3.8.0 changed only traefik's unit), any `services.traefik.*` / `systemd.services.traefik.*` override.

The line also appears redundant: crash recovery for traefik is already covered by [`Restart = "on-failure"` from the nixpkgs traefik module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/traefik.nix#L140), and "restarting gerbil restarts traefik" is already provided by [traefik's `partOf = [ "gerbil.service" ]`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/pangolin.nix#L454).

### Steps to reproduce

1. `services.pangolin.enable = true;` (boots gerbil, pangolin, traefik; all active)
2. Change only traefik.service in the new generation, e.g. add:
     systemd.services.traefik.environment.MARKER = "1";
3. `nixos-rebuild switch`
4. `systemctl show traefik -p Environment` — MARKER is absent;
   `systemctl cat traefik.service` still shows the old unit.
5. `systemctl restart traefik` — only now does MARKER appear.

### Expected behaviour

The stopped traefik.service stays stopped until switch-to-configuration has
daemon-reloaded and starts the new unit; `systemctl cat traefik.service`
reflects the new generation immediately after the switch. (Crash recovery
via Restart=on-failure and gerbil-restart propagation via PartOf=gerbil are
unaffected and don't need Upholds.)

### Screenshots

_No response_

### Relevant log output
```console
# 2026-12-11, switch that changed only traefik.service (bug):
14:44:52 switch-to-configuration: stopping the following units: traefik.service
14:44:52 systemd: Stopping Traefik web server...
14:45:03 systemd: Stopped Traefik web server.                    # traefik inactive, gerbil still active
14:45:03 switch-to-configuration: activating the configuration...
14:45:03 systemd: Starting Traefik web server...                 # <- Upholds restart, from the OLD unit
14:45:03 6cs0imqpjasf…-pangolin-traefik-config-perms[…]: …       # <- previous generation's ExecStartPre runs
14:45:03 systemd: Started Traefik web server.
14:45:03 switch-to-configuration: setting up /etc...
14:45:03 switch-to-configuration: restarting systemd...          # <- daemon-reload loads the NEW unit — too late
14:45:04 switch-to-configuration: starting the following units: traefik.service   # no-op, already active

# 2026-12-16, switch that changed gerbil.service too (differential — no race):
18:18:31 switch-to-configuration: stopping the following units: gerbil.service, …, traefik.service
18:18:41 systemd: Stopped Traefik web server.
18:18:41 systemd: Stopped Gerbil Service.                        # gerbil stopped in the same transaction
                                                                 # (no start of traefik before the daemon-reload)
18:18:43 switch-to-configuration: starting the following units: gerbil.service, …, traefik.service
```
### Additional context

Real-world impact on the host where this was diagnosed: three switches in a
row (2026-12-08, -09, -11) left traefik running the old unit; each manual
workaround iteration looked like it "didn't work" because the old unit kept
running. The module is otherwise excellent — this is just the one line.

Workaround in use here:
  systemd.services.gerbil.upholds = lib.mkForce [];

Suggested fix: drop the `upholds = [ "traefik.service" ]` line from the
pangolin module — both of its apparent purposes are already provided by
traefik's `partOf = [ "gerbil.service" ]` and `Restart = "on-failure"`.

Related but different pangolin-module issues checked: #588978 (acme.json
permissions), #471071 (traefik module User= hardcoding) — neither covers this.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.67, NixOS, 27.05 (Axolotl), 27.05.20261215.0e38b80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/7h7rlkx7mp8w7v5ga1vpzizh8knmrxkp-source`

### Notify maintainers

@jackrosenberg  @water-sucks

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/603354
