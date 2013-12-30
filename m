From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Investigate system(3) without /bin/sh
Date: Mon, 30 Dec 2013 16:21:22 +0000
Message-ID: <1434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1434
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As can be seen in in #1424, there are occasional problems caused by the `/bin/sh` impurity. While removing it from the chroot or system completely would be a lot of work because of shebang scripts, it should be doable to at least make `system(3)` not rely on `/bin/sh`. I'll come up with an implementation and hopefully it will be acceptable to merge.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1434
