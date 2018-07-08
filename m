From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] buildSupport: add helpers for verifying code signatures
Date: Sun, 08 Jul 2018 21:23:50 +0000
Message-ID: <43233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43233
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Many projects provide signed source tarballs or signed binaries, which are currently not checked in nixpkgs. While it's not perfect, I believe that checking signatures provides some security advantage our typical "TOFU" workflow of implicitly trusting changed sha256 hashes.

The main reason is that, as opposed to sha256 hashes, public keys are usually long term, so we can invest more time to verify them initially, and after doing this once, malicious changes are more likely to be spotted.

This PR proposes some simple helpers for checking code signatures. It also provides some examples on how to use them.

###### Things done

- `fetchpgpkey` is an extension of `fetchurl` that fetches a PGP public key to the nix store and verifies its fingerprint with `gpg`. It still needs a sha256 because it is based on `fetchurl`.  (I have experimented with an alternative implementation using `builtins.fetchurl` and just a fingerprint, no sha256, but that is not strictly a fixed-output derivation).

- `verifySignatureHook` sets up signature verification and adds a `preUnpackHook` to automatically verify the signature `srcSignature` of `src` with `signaturePublicKey` when present. Verification can also be triggered manually using the shell functions defined in the hook.

- Implemented 3 different examples for various use cases of the hook. These examples are for demonstartion and may or may not be merged with this PR. 

    - `samba4`: the tarball is signed, but the signature is for the uncompressed tar archive. The hook has an option for this.
    - `tor-browser-bundle-bin`: provides signed tarballs but there's not standard unpack phase, so the verification must be triggered manually in `buildCommand`
    -  `1password`: the tarball contains a signed binary and the signature file, so verification is done in `checkPhase` here.

###### Possible future work

Enhance `fetchgit` to verify signed revisions using `git verify-commit`.

---

cc @matthewbauer @jb55 @garbas

---
GitHub: https://github.com/NixOS/nixpkgs/pull/43233
base-commit: 5051c68c73d6f0fefd0fee25573dbb6c88696e37
