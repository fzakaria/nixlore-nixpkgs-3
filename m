From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-cryptonite does not work on older CPUs
Date: Fri, 06 Mar 2020 19:32:52 +0000
Message-ID: <81915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81915
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Haskell package `cryptonite` uses the AES-NI CPU extension [1] by default. This means that the binary won't work properly on older CPUs that don't support that extension. We actually have that problem with some of Hydra's build slaves. Currently, we see occasional test suite failures [2] when the build is scheduled to a build slave that lacks support for AES-NI, because the test suite runs a "broken" binary on that machine.

How should we remedy that issue? There are two obvious choices:

1. Disable AES-NI support by default to make sure our binaries works on all CPUs, even older ones. This comes at the expense of performance.
2. Keep AES-NI enabled. This means we'll have full performance, but the binary will crash on older CPUs, probably without a good explanation of what is going on.

Which one is preferable? Are there other options?

[1] https://en.wikipedia.org/wiki/AES_instruction_set
[2] https://github.com/haskell-crypto/cryptonite/issues/314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81915
