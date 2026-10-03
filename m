From: "sophronesis" <sophronesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hydrascale: init at 1.8.2; nixos/hydrascale: init
Date: Sat, 03 Oct 2026 08:30:38 +0000
Message-ID: <569707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569707
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261003083038.rNNhWVsadkYZog0NpqWGqswZrLu-NeYaYrBPGCO7J_w@z>

Hydrascale runs several Tailscale tailnets on one Linux host at the same time. It starts one `tailscaled` per tailnet, each in its own network namespace, and reconciles the host toward a YAML config: host routes, MagicDNS for each tailnet, local reachability rules (iptables), and Headscale control servers.

Homepage: https://github.com/Crank-Git/Hydrascale

The binary calls `ip`, `ss`, `iptables`, `sysctl`, `tailscale` and `tailscaled`. They are added with `--suffix PATH`, so a system tailscale takes precedence when one is installed. The package also installs the upstream unit file, the one `hydrascale install` writes to `/etc/systemd/system`, with the store paths patched in.

`hydrascale install` cannot run on NixOS, because it copies itself to `/usr/local/bin` and writes to `/etc/systemd/system`, so this PR also adds a module, `services.hydrascale`:

- `settings` is freeform YAML, written to `/etc/hydrascale/config.yaml`. That is the default path, so the CLI (`hydrascale status`, `hydrascale tailscale <id> -- ...`) uses the same file as the daemon. The daemon and its web console can rewrite the file at runtime. Every activation resets it.
- The module loads the packaged unit through `systemd.packages` and adds reload on config change, `services.tailscale.package` on the service's `PATH`, and the state directory. It also enables IPv4 forwarding and marks the host-side veths unmanaged in NetworkManager.

`nixosTests.hydrascale` (also `passthru.tests`) starts a headscale server, a plain tailscale peer, and a hydrascale node. It checks that the node joins the tailnet from inside its namespace, that the host reaches the peer through the namespace, and that the peer reaches the node.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

The package runs on a NixOS x86_64-linux host as a systemd service, with a Headscale tailnet in its own netns next to the host's regular tailscaled. The module's VM test passes on x86_64-linux, and `nixpkgs-vet` passes. The nixpkgs-review result above covers the first revision, which contained only the package.

This PR was drafted with Claude Code (claude-opus-5-5). I reviewed the change and tested it myself.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569707
base-commit: 699bc9ef220ffdb420e8b3419007b508ce661d60
