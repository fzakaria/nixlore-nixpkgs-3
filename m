From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Testing `nixos-rebuild switch`
Date: Sat, 03 Dec 2016 21:48:36 +0000
Message-ID: <20886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20886
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are many tests in nixos to test some functionality but only a few of them test activating or deactivating that functionality. Because of that, NixOS tends to be "don't forget to reboot machine after `nixos-rebuild switch`"

Specifically, avahi service works, but enabling it doesn't https://github.com/NixOS/nixpkgs/issues/19034 . Fix is proposed (https://github.com/NixOS/nixpkgs/pull/20871), but I think there should be an automated way to test enabling/disabling/upgrade of a service.

I tried some time ago to write such test (for https://github.com/NixOS/nixpkgs/pull/15815), but was hit with immutable `/nix/store` in test machine, so I have no idea how to do that properly.

cast @kampfschlaefer for suggestions

(of course, not everything can be enabled/disabled on `switch`. Perhaps this can be documented as test too)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20886
