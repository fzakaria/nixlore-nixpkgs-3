From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/50] remove vala namespace
Date: Sun, 21 Aug 2016 17:27:20 +0000
Message-ID: <17898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17898
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://github.com/NixOS/nixpkgs/issues/17869

This is a zero-sum namespace-only change that removes the default vala package name in favor of vala_0_23. It shouldn't lead to any recompilation.

What prompted this was some runtime errors followed by realization vala major versions track glib and break both backwards and forwards.

With this change, maintainers will no longer just put vala, not realizing the runtime issues an incorrect version triggers.

Note: Done manually.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17898
base-commit: 159412db2e74c5687a0d23c4e926bddf5fbfe48c
