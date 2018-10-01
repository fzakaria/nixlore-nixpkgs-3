From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking issue for partitioning instructions issues
Date: Mon, 01 Oct 2018 16:00:11 +0000
Message-ID: <47602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47602
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a tracking issue created only to track the different issues and pull requests related to the partitioning instructions in the manual.

### The `fdisk` instructions in the manual may not be working right.

They may show more than one issue, the ordering of the partition may not match the expected ones for the following installation instructions, and the bootable flag might not be set properly.

 * https://github.com/NixOS/nixpkgs/issues/39354
 * https://github.com/NixOS/nixpkgs/pull/46309
 * https://github.com/NixOS/nixpkgs/pull/39942
 * https://github.com/NixOS/nixpkgs/pull/45478
 * https://logs.nix.samueldr.com/nixos/2018-10-01#1611513;
 * https://logs.nix.samueldr.com/nixos/2018-10-01#1538353591-1538353667;

* * *

This issue is meant to track the problem and ask for help in finding a proper resolution. Not asking for others to write up, but asking to see if there would be issues in recommending things other than `fdisk`.

I, myself, am extremely reluctant into fixing this using other `fdisk` incantations. They pretty much look like a self-selecting filter by obscurity. I would lean much more towards using `parted` commands, [like our installers tests do](https://github.com/NixOS/nixpkgs/blob/0ff4bb5f875afe8eb208bbabb3f52dc29539d2bc/nixos/tests/installer.nix#L280-L284). (Though, not using `--script`).

Interfaces like `parted` are probably easier to reason about than single-letter commands which's meaning may change again in the future. They would also reduce the verbosity of the steps; it would be a set number of instructions, one per actual action, instead of a list of commands. (One for the disk format, one for setting the boot flag, and one per partition.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47602
