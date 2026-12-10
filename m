From: "lhecker" <lhecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/firewalld: Fix zones not allowing for target=default
Date: Thu, 10 Dec 2026 15:56:45 +0000
Message-ID: <600389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600389
X-GitHub-Login: lhecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210155645.AOcNc6OH-oBOvy5BeEHOJ20RQ-j_c1YJtxqiw2okB1A@z>

`services.firewalld.zones.<name>.target` doesn't allow to omit the target. However, with firewalld this is the only way to generate a `meta l4proto { icmp, ipv6-icmp } accept` block while rejecting all other packets. Notably, omitting the target is firewalld's default and matches the public, external, etc., zones: https://firewalld.org/documentation/man-pages/firewalld.zone.html#zone

Typically, firewalld users will not notice this issue, because the builtin `allow-host-ipv6` policy permitts sufficient ICMPv6 from ANY to HOST to get IPv6 working. However, it is often advisable to disable the `allow-host-ipv6` policy, blocking e.g. local Docker from accessing the host's network entirely, and only opening up ICMP for specific zones. (Is this a pro-tip for others? :D) After disabling `allow-host-ipv6`, the most convenient way to open up ICMP then is omitting the target, which this PR will now allow for.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/600389
base-commit: 6daa259a126b71eadb1ac9d1f6e14e2540c1b46d
