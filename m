From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/network-interfaces: don't warn about per-interface sysctls at boot
Date: Fri, 25 Dec 2026 20:41:52 +0000
Message-ID: <607374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607374
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225204152.KIjpwZLCZnFOZE35MUcj8KpU5c3wghL2dLIHAHvQWyg@z>

Closes #573091.

Each entry in `networking.interfaces` adds `net.ipv4.conf.<name>.proxy_arp` and `net.ipv6.conf.<name>.use_tempaddr` to sysctl.d. At boot, `systemd-sysctl.service` usually runs before the interface exists. It then logs a warning for each key, for example:
```
Couldn't write '0' to 'net/ipv4/conf/enp0s31f6/proxy_arp', ignoring: No such file or directory
```
The failed write is harmless, because systemd's `99-systemd.rules` reruns systemd-sysctl for each network interface that appears, limited to that interface's keys.

This PR prefixes the two keys with `-`, so the early failure is logged at debug level only.

There are two behaviour changes:

- A misspelled interface name no longer produces this warning at boot. The warning also appeared for correctly named interfaces, so it was a poor signal for typos.
- Defining a key without the prefix, such as `boot.kernel.sysctl."net.ipv4.conf.eth0.proxy_arp"`, now overrides the value from `networking.interfaces` instead of failing evaluation.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607374
base-commit: edab817dd192039e555fcff47fb34ed2cfece6d6
