From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Make UEFI installer test release critical
Date: Fri, 18 Aug 2017 12:28:53 +0000
Message-ID: <28370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28370
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be (mostly) working fine, based on the history:

https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.installer.simpleUefiGummiboot.i686-linux/all
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.tests.installer.simpleUefiGummiboot.x86_64-linux/all

I do see one failure due to a race condition during partitioning in https://hydra.nixos.org/build/54464614 but as far as I can tell that isn't specific to EFI partitions.

Fixes https://github.com/NixOS/nixpkgs/issues/14956

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28370
base-commit: cc1c817fdc8b8d48a69722518d1e923e8b648b92
