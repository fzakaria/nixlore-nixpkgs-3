From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pharo vm: Add cairo as runtime dependency
Date: Sun, 03 Apr 2016 01:57:41 +0000
Message-ID: <14414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14414
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a work in progress attempt to make Cairo (libcairo) available in Pharo.

The specific problem I see is that when I run the [Moose 6.0 image](https://ci.inria.fr/moose/job/moose-6.0/lastSuccessfulBuild/artifact/moose-6.0.zip) then Roassal does not work. Can reproduce by opening Roassal Examples from the World menu and clicking to open one. The problem is that Pharo tries to dynamically load libcairo from a few hard-coded locations (none of which are suitable with nix).

Here is the local hack that I am using right now to make this actually work:
![pharoscreenshot 1](https://cloud.githubusercontent.com/assets/13791/14230269/1c3d8c16-f950-11e5-9218-0a1cd645ba7c.png)

Any tips on how to do this properly @DamienCassou?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14414
base-commit: 8c6f5ecf8f650af76034bf516392428449814b4d
