From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos copySystemConfiguration: enable by default
Date: Wed, 13 Jul 2016 14:41:47 +0000
Message-ID: <16922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16922
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

system.copySystemConfiguration copies /etc/nixos/configuration.nix into the system derivation at build time.  This can be very useful for debugging, but is much more useful if it was enabled before problems were encountered; however, users are not likely to realize they need this feature until it is too late.

Previously, this feature was not enabled by default because [it did not work with chroots](http://lists.science.uu.nl/pipermail/nix-dev/2010-April/004273.html) (see #7974).  That issue was fixed in e1901a1.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16922
base-commit: d2435933c0a2c8981992fa73a10523af4d15b96b
