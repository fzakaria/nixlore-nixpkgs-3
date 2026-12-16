From: "mcnesium" <mcnesium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/pangolin: run gerbil wg0 fix as root, drop traefik upholds
Date: Wed, 16 Dec 2026 21:29:09 +0000
Message-ID: <603415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603415
X-GitHub-Login: mcnesium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216212909.JSZE-x-bSCblsCx0b8JfrKFdMPEj4TYv2mD6ZDJLcmQ@z>

gerbil sets `Upholds=traefik.service`, which restarts traefik whenever it stops. During a `switch-to-configuration` that changes `traefik.service`, upholds restarts traefik from the still-loaded old unit between the stop and the daemon-reload, so the newly deployed unit never starts and traefik keeps running one generation behind until restarted manually.

The upholds was load-bearing only for first boot: gerbil’s wg0-fix `ExecStartPost` calls `systemctl restart gerbil` as the `gerbil` user, which polkit denies:

    systemctl[973]: Failed to restart gerbil.service: Access denied
    gerbil.service: Control process exited, code=exited, status=4/NOPERMISSION

The failing `ExecStartPost` fails gerbil and the pending traefik start job with it because of `result='dependency'` and the upholds-triggered restart then rescued it. Prefixing the command with + runs it with full privileges (systemd.service(5)), so the intended self-restart works and first boot comes up cleanly. With the root cause fixed, the upholds is no longer needed. traefik keeps `Restart=on-failure` and `partOf=gerbil`.

Tested with `nixosTests.pangolin` on x86_64-linux.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

@ofborg test pangolin

Fixes: #603354

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603415
base-commit: 8380553ddd15a81a4122d0b2cf61700441499f70
