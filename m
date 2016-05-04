From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mdadm: call /var/setuid-wrappers/sendmail instead of /usr/sbin/sendmail
Date: Wed, 04 May 2016 13:33:16 +0000
Message-ID: <15217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15217
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running `mdadm` in `--monitor` mode and I would like it to send emails when RAID events occur. Unfortunately `mdadm` hard codes the sendmail command to `/usr/sbin/sendmail` which doesn't exist in NixOS. 

I'm not sure setting the command to `/var/setuid-wrappers/sendmail` is the best fix since that only exists on NixOS. Maybe it's better to just set it to `sendmail` and allow `mdadm` to look it up in the `PATH`. However the current fix works for me.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15217
base-commit: 0f1293a4883d967b39410e131753f40dc38496ca
