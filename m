From: "Davorak" <Davorak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix xorg-server on vmware - was: Fix to make xlibs.xf86videovmware build
Date: Wed, 27 Feb 2013 05:56:33 +0000
Message-ID: <338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338
X-GitHub-Login: Davorak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request along with adding vmware to the default list of options for services.xserver.videoDrivers, see nixos pull request [1] should fix xserver on vmware.

[1] https://github.com/NixOS/nixos/pull/107

This pull request contains a fix for pkgs.xlibs.xf86videovmware that allow it to build by adding the pixman library header files to CFLAGS.

Additional information:
- nixos - 0.2pre4506_...
- xf86videovmware was not building VMware 4.1.4
- This should also allow for the "vmware" option to be used with services.xserver.videoDrivers in `<nixos-config>`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/338
base-commit: 566d5d3fb5497b1bd466bcb8c2bc24678240be87
