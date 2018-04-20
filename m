From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qtmultimedia broken on darwin by gstreamer update
Date: Fri, 20 Apr 2018 23:23:52 +0000
Message-ID: <39289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39289
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In #38149 @bkchr updated all the gstreamer plugins but they no longer build on darwin. This causes 
a lot of Qt packages to fail because gstreamer is a dependency of qtmultimedia. 

They fail to build because of added dependencies such as `wayland` and `libcap` which are not available on darwin. 

Please can we revert these patches until this issue is fixed?

Related: #36932 

cc @LnL7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39289
