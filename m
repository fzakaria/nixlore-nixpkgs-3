From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-iso: Use a simpler disk label
Date: Thu, 05 Jun 2014 20:56:54 +0000
Message-ID: <2838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2838
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When formatting a nixos usb using my windows machine I noticed that the
disk labeling using periods was not compatible with my linux kernel /
udev recognition. When labeling a volume NIXOS_14.10 on Windows, it would show up as
NIXOS_14_10 under NixOS. This meant that /dev/root would never come up at boot time,
preventing the livecd from starting.

This patch works around this issue by eliminating any special characters
other than underscores. The previous versioning didn't seem all that
useful, especially when consdering there are many different version of
the year.month named iso.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2838
base-commit: e68a5b265a96134243a1572f43dfc4ff75dd082b
