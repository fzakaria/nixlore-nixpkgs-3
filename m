From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] connman: 1.26 -> 1.28
Date: Tue, 03 Feb 2015 16:17:29 +0000
Message-ID: <6118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6118
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ConnMan 1.28 was released Sunday, February 1st, 2015.

Upgrading ConnMan is strongly encouraged as this release fixes an issue
with DHCPv6 retransmission timer calculation that causes system load to
jump to 100%. In addition, all WiFi P2P issues encountered with Miracast
have been addressed thanks to persistent the reporting and fixing by
Jussi Kukkonen, Tomasz Bursztyka and Jukka Rissanen.

ConnMan no longer hands off foreground autoscanning to wpa_supplicant as
it causes issues when finding hidden WiFi networks. As a result, the
previously recommended build time option has be removed from the
documentation. wpa_supplicant can still be built with autoscan enabled
but as ConnMan no longer enables it run time the issue is mitigated.

Other changes and fixes include:
- Several fixes for handling IPv6 contexts via oFono (Pasi Sjöholm)
- Fix memory deallocation in exit code paths (Hannu Mallat)
- Use OPEN auth_alg for wpa_supplicant open WiFi networks (Slava Monich)
- A WiFi Access Point with unknown strength now has a proper minimum value
  which translates to a service 'Strenght' property of 30 (Patrik Flykt)
- Fix byte order in DHCP server identifier (Jukka Rissanen)
- Properly cancel an ongoing service connect if the Agent exits
  (Patrik Flykt)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6118
base-commit: 007feb911d5570a8c29c081a912810e65d6e9764
