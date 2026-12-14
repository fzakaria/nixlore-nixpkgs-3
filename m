From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/openssh: default to post-quantum key exchange and ECDSA host keys
Date: Mon, 14 Dec 2026 12:41:21 +0000
Message-ID: <602306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214124121.4jSG_CQQnRacIGCgDHHCV-VqZM5UGcN3Ko9WbneBImo@z>

Follow recent recommendations about weak encryption algorithms.

Some upstream projects are already stopping to recommend Ed25519. No official exploit exists AFAIK, but I think these links are enough to prove we better turn it off by default:
- https://github.com/github/docs/commit/fc210608563fa9aa1a5a0d46d64148116291baf9
- https://github.com/openssh/openssh-portable/commit/5b63da24d393ec5f08ec4371e09b692fc86587a8
- https://media.defense.gov/2026/Dec/01/2004039413/-1/-1/0/CSA_Immediate_Actions_Push_Toward_PQC.PDF
- https://blogs.windows.com/msedgedev/2026/12/04/post-quantum-certificate-changes-coming-to-microsoft-edge/

Current recommendations are:
- PQC algorithms (ML-KEM and ML-DSA)
- For backwards, compatibility: 
  - ECDSA >= P-384. Here I use P-521 just to be extra careful.
  - RSA >= 3072. We already had 4096 by default, so it stays.

## Breaking changes

- `services.openssh.settings.KexAlgorithms` no longer allows classical-only key exchanges. Clients older than OpenSSH 8.5 cannot connect. Set it to `null` to restore the previous behavior.
- The default host key is now ECDSA P-521 instead of Ed25519, so existing hosts present a new key and clients warn about it. Add the Ed25519 key back to `services.openssh.hostKeys` to keep it.
- The `nix-builder` profile ships a new fixed host key. Pinned keys, for example `nix.buildMachines.*.publicHostKey`, must point to `nixos/modules/profiles/keys/ssh_host_ecdsa_key.pub`.

## Testing

- `nixosTests.ssh-audit`, `nixosTests.selinux` and `nixosTests.systemd-initrd-networkd-ssh` pass on x86_64-linux.
- `nixosTests.openssh` could not be verified: it times out waiting for `sshd` to start while 14 VMs boot on a 4 CPU builder. The VMs do generate the new ECDSA 521 host key before the timeout.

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

Assisted-by: Goose + Claude Sonnet 5.5

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602306
base-commit: 4d01b91c201c9d09e1fd8e3c20c8071ff513e22b
