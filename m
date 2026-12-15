From: "friedrich" <friedrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Update nixos/hans to version 2.0.0 and harden the module
Date: Tue, 15 Dec 2026 18:48:24 +0000
Message-ID: <602901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602901
X-GitHub-Login: friedrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215184824.S1qbfW0Q1_d0c-315NS6fCWWhYtD0rjC3BOdOvpXiOU@z>

Updates [Hans](https://github.com//friedrich/hans) to the latest major version and makes several improvements to the module:

* Updates Hans from version 1.1 to version 2.0.0: [CHANGES](https://github.com/friedrich/hans/blob/v2.0.0/CHANGES).
  * Hans was rewritten in Rust, and the derivation was therefore adapted.
  * Options `server.passwordFile`, `clients.<name>.passwordFile` are now required.
* Cleaned up options:
  * Added `package`.
  * Renamed `server.ip` to `server.network`, as it refers to the allocated network, not the server IP address.
  * Renamed `server.respondToSystemPings` to `server.respondToPings`.
  * Moved away from taking additional command line arguments as a string in `server.extraConfig` and `clients.<name>.extraConfig`. Takes them as a list of strings in `server.extraArgs` and `clients.<name>.extraArgs` instead.
  * The old options still work with a warning.
* Runs the service sandboxed with only `CAP_NET_RAW` and `CAP_NET_ADMIN`.
* Restarts the server when it exists, as the client already did.
* Wait for the network to become online to start the client so that DNS resolution succeeds.
* Change disabling kernel echo replies (`net.ipv4.icmp_echo_ignore_all=1`) to only be in effect while the server is running. Before it disabled replies already at boot with `boot.kernel.sysctl`.
* Added a NixOS test.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
- [Nixpkgs Release Notes]
  - [x] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
GitHub: https://github.com/NixOS/nixpkgs/pull/602901
base-commit: 09464099055edf8432f04ec6d2bb831a3477c598
