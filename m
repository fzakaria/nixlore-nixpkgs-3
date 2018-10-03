From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Manual: reviews partitioning steps
Date: Wed, 03 Oct 2018 02:36:46 +0000
Message-ID: <47697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47697
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## I want to read

 *  ~~HERE: https://stuff.samueldr.com/tmp-manual/index.html#sec-installation~~ probably removed or now irrelevant.

The contents under 2.2 is the main star; that's what changed.

There were some fixups in 2.1 to make it more truthful to our modern times, but 2.3 wasn't touched a bit. The summaries under 2.4 are updated to match.

## FAQ

#### With UEFI partitioning, why is the ESP created last?

This is so that both the swap and root partition share the same index (1 and 2) for the following installation instructions. Otherwise, it will become messy and full of "if you're using an ESP, use /dev/sdX1, otherwise use /dev/sdX2". This, also, was how it was previously handled: the ordering was manually fudged using `fdisk` to make the ESP `/dev/sdX3`.

* * *
* * *

###### Main feature

doc: Reviews partitioning instructions to use parted.

The tests in <nixos/tests/installer.nix> are using `parted`, so they are
bound to be better tested than `fdisk`.

This is brought on by a couple issues, plus reports on IRC that the
`fdisk` instructions didn't work as expected.

 * #39354
 * #46309
 * #39942
 * #45478

Care was taken so that the other documented steps did not need changes.

In all this kerfufle, a slight re-organization of the Chapter has been
made, allowing better deep linking.

###### Additional changes

doc: installing-usb: removes notes about unetbootin.

They are known to cause more issues than solving issues; futhermore
using `dd` should work everywhere without fail.

doc: installing-usb make macOS note a note.

While it seemingly brings more attention to the macOS notes with the
default docbook template, it better represents which parts of the
section are about macOS, and which parts are simply in the flow of the
text; otherwise the last paragraph may be lost into the details for
macOS.

###### Things done

 * ✔️ Built the manual `nix-build nixos/release.nix -A manual.x86_64-linux`.
 * ✔️ `make format`.
 * ✔️ Tested the partitioning instructions to give the expected results in the expected order for the following steps.

 * * *

Everyone listed: please comb and find all nits to pick, please and thank you!

cc @vcunat @edolstra changes a bunch of text on a tight schedule.

cc @grahamc as it touches documentation

cc @7c6f434c @matthewbauer @timokau @ryantm who looked at the blocking issue and left comments or thumb ups.

Fixes #47602

---
GitHub: https://github.com/NixOS/nixpkgs/pull/47697
base-commit: f2b3bbe44e4f7e220ecb1308d1acdac5e6a0f8ba
