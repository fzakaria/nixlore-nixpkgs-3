From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kmod: 23 -> 24 and update kmod-blacklist-ubuntu to zesty
Date: Wed, 22 Mar 2017 20:28:30 +0000
Message-ID: <23890.c288528788@nixpkgs.nixlore.dev>
In-Reply-To: <23890@nixpkgs.nixlore.dev>
References: <23890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23890#issuecomment-288528788
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating the kmod blacklist broke our X tests (bisected).  Good test case: `nix-build nixos/release.nix -A tests.i3wm.x86_64-linux` &ndash; the X log will end with:
```
(II) modesetting: Driver for Modesetting Kernel Drivers: kms
(EE) open /dev/dri/card0: No such file or directory
(WW) Falling back to old probe method for modesetting
(EE) open /dev/dri/card0: No such file or directory
(EE) Screen 0 deleted because of no matching config section.
(II) UnloadModule: "modesetting"
(EE) Device(s) detected, but none match those in the config file.
(EE)
Fatal server error:
(EE) no screens found(EE)
(EE)
Please consult the The X.Org Foundation support
   at http://wiki.x.org
 for help.
(EE) Please also check the log file at "/dev/null" for additional information.
(EE)
(EE) Server terminated with error (1). Closing log file.
```
(then the service will restart a few times and later the test will wait for a timeout.)

Any ideas why this happens?  Note that we've picked this problem into 17.03 as well /cc @globin.
