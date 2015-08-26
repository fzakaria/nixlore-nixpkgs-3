From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix NetworkManager connection sharing
Date: Wed, 26 Aug 2015 22:05:55 +0000
Message-ID: <9463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9463
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NetworkManager's connection sharing doesn't work for me on the current nixos-14.12 channel (8f11a84), partly because of bug #7593.  Here are the fixes I made to get it working again.  This allows NM to create networks in ad-hoc and access point modes.  I applied these patches on top of 8f11a84, successfully created ad-hoc and AP networks, and connected a Wii U to the AP network.  I haven't tested these patches against master because of the large build required (it's not convenient for me to do that right now).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9463
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
