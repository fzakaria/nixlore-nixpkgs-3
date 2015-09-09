From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stopping display-manager leads to black screen on 15.09
Date: Wed, 09 Sep 2015 17:21:14 +0000
Message-ID: <9755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9755
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS 15.09 (f9799e7), if I stop `display-manager.service`, then my laptop's display powers off and doesn't come back, even if I start the service again and try switching back and forth between the X server and the ttys.  I'm on an ASUS N550JK with:

```
$ lspci -knn
...
00:02.0 VGA compatible controller [0300]: Intel Corporation 4th Gen Core Processor Integrated Graphics Controller [8086:0416] (rev 06)
        Subsystem: ASUSTeK Computer Inc. Device [1043:11cd]
        Kernel driver in use: i915
01:00.0 3D controller [0302]: NVIDIA Corporation GM107M [GeForce GTX 850M] [10de:1391] (rev a2)
        Subsystem: ASUSTeK Computer Inc. Device [1043:11cd]
```

and I'm only using the Intel card (I have the nouveau kernel module blacklisted, previously it was causing problems).

Curiously, having the X server restart at the end of a session isn't problematic.

Works fine on 14.12 (0341382).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9755
