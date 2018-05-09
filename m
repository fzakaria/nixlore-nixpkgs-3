From: "ngortheone" <ngortheone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Do not kill udev during boot
Date: Wed, 09 May 2018 15:48:54 +0000
Message-ID: <40230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40230
X-GitHub-Login: ngortheone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/39867

So main culprit was `udevadm control --exit || true` during initrd stage. I don't know what kind of fix was that, but it is definitely outdated, and in generally killing udev is not a good idea.
Basically what was happening - when nvme device did not appear immediately and udev was killed there were no links to device created in `/dev/device-by*` that was causing inability to mount root volume. 


NVME devices may appear with some delay, so I had to add `waitDevice` to growpartition script, to ensure that root volume is resized even when device is delayed.

Tested on m5 and m4 instances.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40230
base-commit: a1eea8454dc1c1a68d060aaff342584fda0d261a
