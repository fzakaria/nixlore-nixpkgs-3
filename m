From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add option to power up bluetooth controller
Date: Sat, 11 Feb 2017 22:00:15 +0000
Message-ID: <22685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22685
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I have been using a udev rule to automatically power up the default bluetooth controller however after the upgrade to systemd 232 this method stopped working due to a change in the systemd-udevd unit.
A possible fix (found [here](https://bbs.archlinux.org/viewtopic.php?id=220315)) is to add `AF_BLUETOOTH` to the `RestrictAddressFamilies` option. 

So I added this fix and also an handy option which implements the power up rule.

###### Things done
I tested this change and it's working ok.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22685
base-commit: 824d82fa0f6fdd1b2213020283d8bd7aa77738b1
