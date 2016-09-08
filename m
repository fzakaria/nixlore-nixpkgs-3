From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: I need to override init= for systemd-bootchart
Date: Thu, 08 Sep 2016 16:54:47 +0000
Message-ID: <18445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18445
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to package systemd-bootchart (https://github.com/systemd/systemd-bootchart) and I need to override the _init=_ pid0 kernel parameter. Unlike the many alternative init issues raised in the past (https://github.com/NixOS/nixpkgs/issues/18082 recently), systemd-bootchart is part of systemd and should be made a part of the module so it could be a simpler case to solve.

Currently, I got most of the boring stuff mostly worked out in a wip module (https://gist.github.com/RamKromberg/21f64797e972564139c8ac84c364b943) except for sticking it all into the systemd unit (https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd.nix) so the conf file will actually get written. While I could just link that conf elsewhere, overriding the _init=_ kernel command line isn't so straightforwards.

So, any thoughts?

p.s. Also, if anyone wants to pick up it where I left it off and push it on their own, I won't mind :D

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18445
