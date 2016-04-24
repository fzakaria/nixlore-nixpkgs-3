From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No UEFI installer tests
Date: Sun, 24 Apr 2016 18:26:10 +0000
Message-ID: <14956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14956
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment there are no UEFI installer tests. These were removed previously because they were broken at the time (https://github.com/NixOS/nixpkgs/commit/92837f2dbf2bf3691f3f82548ed29ce6cd79155d). @domenkozar raised the issue in #14902. [There are quite a few installer tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/installer.nix) at the moment, but none of them use GPT and none of them use Gummiboot. UEFI is probably being used quite a lot nowadays, so automated tests seem appropriate.

There are however tests that cover booting the ISO using UEFI, but they aren't being used to actually install a NixOS system. They do not cover a separate boot partition with GPT and do not cover generating Gummiboot configuration.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14956
