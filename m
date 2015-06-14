From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot connect with updated wpa_supplicant
Date: Sun, 14 Jun 2015 20:25:17 +0000
Message-ID: <8332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8332
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I previously reported, with no satisfactory response from the package maintainers:

As reported on the [hostapd mailing list](http://lists.shmoo.com/pipermail/hostap/2015-April/032685.html), wpa_supplicant-2.4 cannot connect to enterprise wireless networks, particularly ones with Cisco equipment. Because the wpa_supplicant developers are refusing to do anything about it, [at least one distribution](http://lists.shmoo.com/pipermail/hostap/2015-May/032748.html) has downgraded to wpa_supplicant-2.3. There is a workaround (see previous link), but it requires users to edit their configurations (which is disruptive) and NetworkManager users (who use wpa_supplicant transitively) cannot do that.

This breaks network connectivity for (at least) NetworkManager users who connect to a Cisco wireless network. I think we can agree, that level of breakage is not acceptable in a stable release. The options I see are (in order of increasing security and effort):
1. Downgrade wpa_supplicant,
2. Keep wpa_supplicant-2.4, but disable TLS 1.2 by default, or
3. Patch NetworkManager to disable TLS 1.2 in wpa_supplicant by default.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8332
