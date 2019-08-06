From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kernel/modules-closure.sh: fix the modules closure
Date: Tue, 06 Aug 2019 22:14:18 +0000
Message-ID: <66235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66235
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to this commit the modules closure could reference nonsensical
pieces of data in to form of module parameters. These were treated as
separate modules.

###### Motivation for this change
resolving #57421

###### Things done

I tested this on my own device, but since this touches a core part, it should probably get some real testing.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66235
base-commit: e848ee5136996d11541696b11325b6945e1cf60b
