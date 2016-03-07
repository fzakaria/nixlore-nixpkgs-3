From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] amd-non-free: init @ 15.12
Date: Mon, 07 Mar 2016 21:11:44 +0000
Message-ID: <13749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13749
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

Please note that this driver still does not support xserver 1.18.
We are waiting for AMD to patch in support for 1.18 in their next release.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13749
base-commit: bcfb3dd9c605bf68730757cc60d01dec91f009f2
