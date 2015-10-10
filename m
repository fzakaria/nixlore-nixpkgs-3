From: "Emm" <Emm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Connman systemd unit is incorrect
Date: Sat, 10 Oct 2015 21:16:45 +0000
Message-ID: <10314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10314
X-GitHub-Login: Emm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Connman doesn't work out of the box. Currently, it appears to start before wpa_supplicant finishes and hence gives a "no carrier" error when scanning for wifi.

It should probably have a "Wants" dependency on wpa_supplicant to ensure proper dependency order.

At the moment, systemctl claims that connman has been active since 2min 13s, but wpa_supplicant since only 41s.

This is on 15.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10314
