From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: fix build
Date: Wed, 20 May 2020 08:59:24 +0000
Message-ID: <88111.c631341549@nixpkgs.nixlore.dev>
In-Reply-To: <88111@nixpkgs.nixlore.dev>
References: <88111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88111#issuecomment-631341549
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisection leads me to
```commit c71ab32a678a98ce1ec069956bc55d6ea606f55c
Author: John Ericson <John.Ericson@Obsidian.Systems>
Date:   Mon Apr 27 22:39:58 2020 -0400

    pkg-config-wrapper: Init
    
    This fixes longstanding build issues

 pkgs/build-support/pkg-config-wrapper/add-flags.sh |  12 +++
 pkgs/build-support/pkg-config-wrapper/default.nix  | 117 +++++++++++++++++++++
 .../pkg-config-wrapper/pkg-config-wrapper.sh       |  21 ++++
 .../build-support/pkg-config-wrapper/setup-hook.sh |  29 +++++
 .../python-modules/pkgconfig/default.nix           |   2 +-
 pkgs/development/tools/misc/pkg-config/default.nix |   2 -
 .../tools/misc/pkg-config/setup-hook.sh            |   6 --
 pkgs/test/cross/default.nix                        |  14 +++
 pkgs/top-level/all-packages.nix                    |  17 ++-
 9 files changed, 208 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/build-support/pkg-config-wrapper/add-flags.sh
 create mode 100644 pkgs/build-support/pkg-config-wrapper/default.nix
 create mode 100644 pkgs/build-support/pkg-config-wrapper/pkg-config-wrapper.sh
 create mode 100644 pkgs/build-support/pkg-config-wrapper/setup-hook.sh
 delete mode 100644 pkgs/development/tools/misc/pkg-config/setup-hook.sh
```
