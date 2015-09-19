From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] Remove Qt 5.3
Date: Sat, 19 Sep 2015 15:13:52 +0000
Message-ID: <9943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9943
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request removes Qt 5.3 from Nixpkgs. We have had Qt 5.4 for a long time now, and almost all packages have finally been updated to use it.

I bumped the Qt dependency on the following packages:
- hsqml: build in progress (takes a long time because it needs `qt5Full`)
- mgba: build OK
- linssid: build broken, a vendored dependency seems to be incompatible /cc @bjornfor 

As many are probably now aware, I am currently in the process of updating to Qt 5.5 / KDE Frameworks 5.14. This is the first of several incremental changes resulting from that effort. Qt 5.3 was the last version which had monolithic packages; for Qt >= 5.4, we carry each submodule separately in Nixpkgs. I want to have packages that depend on Qt built with each available version of Qt. This is absolutely necessary for libraries, but it may be nice for other packages, too. To do this, I need all the packages depending on the split Qt packages.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9943
base-commit: 8e6b1c21d74b10174c3154e35c15d1122feb46e7
