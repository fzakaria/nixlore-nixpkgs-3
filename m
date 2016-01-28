From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos systemPackages: rework default outputs
Date: Thu, 28 Jan 2016 10:41:36 +0000
Message-ID: <12653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12653
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Now `pkg.outputUnspecified = true` but this attribute is missing in
  every output, so we can recognize whether the user chose or not.
  If (s)he didn't choose, we put `pkg.bin or pkg.out or pkg` into
  `systemPackages`.
- `outputsToLink` is replaced by `extraOutputsToLink`.
  We add extra outputs _regardless_ of whether the user chose anything. (EDIT: this is why I didn't consider 7410c8fbc896ab good enough.)
  It's mainly meant for outputs with docs and debug symbols.
- Note that as a result, some libraries will disappear from system path.

/cc people who touched these things: @edolstra, @lethalman, @dezgeg. Comments are welcome! I expect to merge in a few days.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12653
base-commit: c643ccaa8c91f78b8c89eb87589886b8906d5b38
