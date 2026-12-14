From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/openssh: default to post-quantum key exchange and ECDSA host keys
Date: Mon, 14 Dec 2026 12:41:21 +0000
Message-ID: <602306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214124121.XgSXAWP-Fs0NcPn_2cGHyjWWy2oaaBcJopmFlNWi8yY@z>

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

Commits:

1. `nixos/openssh`: the default `KexAlgorithms` keeps only hybrid post-quantum key exchanges (`mlkem768x25519-sha256`, `sntrup761x25519-sha512` and `sntrup761x25519-sha512@openssh.com`). `sntrup761x25519` stays for clients older than OpenSSH 9.9, and it is not insecure on its own.
2. `nixos/openssh`: the default `hostKeys` drops Ed25519 and serves an ECDSA NIST P-521 key, which also supersedes the P-384 key from #598101.
3. `nixos/nix-builder`: the profile ships a fixed ECDSA NIST P-521 host key instead of the fixed Ed25519 one.
4. Docs and option examples stop recommending Ed25519 and classical-only key exchange.

## Breaking changes

- `services.openssh.settings.KexAlgorithms` no longer allows classical-only key exchanges. Clients older than OpenSSH 8.5 cannot connect. Set it to `null` to restore the previous behavior.
- The default host key is now ECDSA P-521 instead of Ed25519, so existing hosts present a new key and clients warn about it. Add the Ed25519 key back to `services.openssh.hostKeys` to keep serving it.
- The `nix-builder` profile ships a new fixed host key. Pinned keys, for example `nix.buildMachines.*.publicHostKey`, must point to `nixos/modules/profiles/keys/ssh_host_ecdsa_nistp521_key.pub`.

## Testing

- `nixosTests.openssh`, `nixosTests.ssh-audit` and `nixosTests.selinux` pass on x86_64-linux.
- `nixosTests.ssh-audit` is red on master before this change: ssh-audit 3.9.0 flags `ecdsa-sha2-nistp384` as `[fail]`, and that host key entered the defaults in #598101. ssh-audit flags every NIST curve and does not know `ssh-mldsa44-ed25519`, so the test server now serves only an RSA 4096 host key. The test still audits key exchange, ciphers and MACs on both sides.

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

Assisted-by: Goose (Claude Sonnet 5.5)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602306
base-commit: 9fae947fa14d930269bb27873388a661b23b3382
