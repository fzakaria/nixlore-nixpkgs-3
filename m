From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: autoupgrade allows to specify only dates (startAt)
Date: Wed, 18 Dec 2019 11:28:33 +0000
Message-ID: <75861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75861
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using autoupgrade in my NixOS, it allows me to set dates only. On laptop that goes sleep, resume, it means it barely has opportunity to upgrade since the dates can specify just one point in day (or repeat it). So it either does not upgrade or upgrades every specified intervals which might be too often (dates='00/2:00')

So whan is needed is to add `Persistent = true` to the systemd timer used for autoupgrade so it runs upgrade if timer was missed which allows to set dates='00:00' and it either updates at specified time or right after reboot if it did not.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75861
