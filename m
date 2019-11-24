From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos.iso_minimal has a nondeterministic disk guid
Date: Sun, 24 Nov 2019 14:48:28 +0000
Message-ID: <74047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74047
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When building `nixos.iso_minimal.x86_64-linux` twice, the GPT partition has a different GUID.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build ./nixos/release-combined.nix -A nixos.iso_minimal.x86_64-linux`
2. `nix-build ./nixos/release-combined.nix -A nixos.iso_minimal.x86_64-linux --check --keep-failed`
3. use `gdisk` to see the GUID is not consistent (or `diffoscope` at `0x00000238`, https://en.wikipedia.org/wiki/GUID_Partition_Table)

**Expected behavior**
A deterministic GUID

**Additional context**
For additional background on why it's helpful for builds to be reproducible, see https://reproducible-builds.org/

I'd be happy to help hunt down and fix this problem further, but this is rather new territory for me, so I'd appreciate any help

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74047
