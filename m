From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/initrd: add `boot.initrd.credentials`
Date: Thu, 17 Dec 2026 12:55:59 +0000
Message-ID: <603760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217125559.r7ujyARkWsTCeVu2ZDV3xD3n_GxeUVqo8qUGyZ4TMMs@z>

Sort of in similar spirit as https://github.com/NixOS/nixpkgs/pull/493445 , but with (hopefully) less wide-reaching consequences. Instead of just copying the "secrets" to the initrd, we use `systemd-creds` to (potentially) encrypt them beforehand, and again during the initrd phase to (potentially) decrypt them before anything uses them.

I say "potentially", because `systemd-creds` actually supports plaintext secrets by specifying `--with-key=null`, which is also the default in the current setup in order to better maintain backward compatibility with existing configurations. The one "honest caveat" I came across while working on this is that `systemd-creds` doesn't support secrets that are larger than 1 MB in size, so if anyone relies on that, these would have to be split up or copied to the initrd using a different mechanism.

As part of this PR, we introduce a new option set under `boot.initrd.credentials`:

- `boot.initrd.credentials.creds` is added as the future replacement of `boot.initrd.secrets`, and the latter marked as deprecated
- `boot.initrd.credentials.key` specified the value of the `--with-key` argument, with `null` being the default. I thought about making this into an enum, but didn't want to add additional maintainer burden to keep updating this whenever systemd adds new options here, though I could be persuaded otherwise.
- `boot.initrd.credentials.encryptExtraArgs` and `boot.initrd.credentials.decryptExtraArgs` are extra arguments that are appended to the encrypt and decrypt operations respectively. End users can use these to set up actual encryption, e.g. against a TPM policy, or raw PCR registers.

I purposely didn't include any extra plumbing for encrypting against TPM registers / policies / etc., since I believe bootloader options would be better suited for that. Not least to also not instill a false sense of security when encryption is enabled, but secure boot isn't.

The renaming from "secrets" to "credentials" is done in part due to bring the nomenclature in line with that of `systemd-creds`, but also to make the intended use case more obvious. Because even when using encryption, TPMs aren't immune to attacks (see more below). I did leave some parts out on purpose however, like `append-initrd-secrets`, since I know that there are a number of third-party tools that depend on the naming of some of these.

I ran all existing tests that had anything to do with initrd secrets that I could find, and all passed without modification. I also had a clanker whip up a test in a separate commit to assert that encrypting against an emulated TPM works properly, and that the plaintext contents of the secret are nowhere to be found on the initrd before decryption.

For now the new implementation exists alongside the existing `boot.initrd.secrets`, but in the future (targeting 27.11), it's intended for it to serve as a full replacement, either by aliasing `boot.initrd.secrets` to `boot.initrd.credentials.creds` (which should work without requiring any further changes), or by throwing an appropriate error.

#### Background

Right now, "secrets" in the initrd aren't really secret, since even on a system protected with FDE, they have to sit on an unencrypted partition by design. My goal was to implement a way to have these secrets be encrypted as well, so a lost / stolen device doesn't immediately result in the compromise of these secrets. With secure boot now also being supported in-tree by way of limine, having a way to encrypt secrets baked in to NixOS is the logical next step imo.

Note however that both dTPMs and fTPMs can and have been compromised to varying degrees, so any credentials that are encrypted like this should be able to be distrusted easily (e.g. VPN private keys that can just be revoked, or SSH host keys where regenerating them won't lead to disruption and it is possible to distrust them easily), and one should avoid putting long-lived secrets onto unencrypted partitions, or even encrypted partitions that decrypt unattended.

#### AI Use

LLMs were used during the research phase, but didn't write any code of the actual implementation. The new test is 100% turbo vibes however (yes, including the `uhh-ohh-uhh-security` string, lmao).

The code comments in the new test are also AI generated. I've purposely left them in for the initial review pass, but am planning to remove them before merge, to comply with the rule regarding LLM prose in comments.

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
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/603760
base-commit: 5a2972d30f24ba9d051b95996d8fcb75dffa09bc
