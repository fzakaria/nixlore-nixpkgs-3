From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] amd-non-free: init @ 15.12
Date: Mon, 29 Feb 2016 06:23:34 +0000
Message-ID: <13567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13567
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Created new package for AMD proprietary graphics
- Re-used some old code from ati_unfree
- Added patches to enable compilation using gcc5, linux 4.4, etc.
- Added atieventsd service to enable laptop lid support
- Fixed some 32bit lib paths
- Separated the libs, module and applications into individual parts
- Corrected interpreter to ld-linux-x86-64.so.2 for some files
- Removed many unrequired software dependencies
- Added a 'developer' switch to enable lock debugging
- Reduced the amount of files required to be symlinked inside of /run

Please note that this is a proposal and feedback which is constructive and useful will be greatly appreciated.

Fixes: https://github.com/NixOS/nixpkgs/pull/13535
as https://github.com/NixOS/nixpkgs/pull/13535 won't work because some people still need to be able to use the old version of fglrx because this new version does not work for them and they are experiencing bugs with this new fglrx version.

Please note that this driver still does not support xserver 1.18. We are waiting for AMD to patch in support for 1.18 in their next release.

I have spent around three months working on this proposal due to the terrible state at which ati_unfree was in. It is tested and working for me.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13567
base-commit: bc52fa05080b40a2b60fd1a7ab20d4ea510a3807
