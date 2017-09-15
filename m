From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Home directory for user root on Hydra/Linux seems to be /build
Date: Fri, 15 Sep 2017 22:28:30 +0000
Message-ID: <29443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29443
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While analyzing why the dmd bootstrap package still doesn't build on Hydra/Linux but everywhere else (https://github.com/NixOS/nixpkgs/pull/28635#issuecomment-329889053) I came to the realization that the user configuration for _root_ on Hydra/Linux seems to be _/build_ instead of _/root_.
The Unittest of dmd/phobos expects _/root_ and fails. (https://hydra.nixos.org/build/61091111)

Can someone with access to Hydra/Linux verify that the home dir for user root is indeed _/build_ via something like _echo ~root_ .
And is it possible to change it to the standard configuration _/root_?

### Steps to reproduce

The problem can be reproduced on other machines if the home directory for user root is changed to something different. e.g.: `usermod -m -d /build root`
And the build for dmd from nixpkgs/Master (Commit 3b5245f0c4bab768cb69b72553def28d0a426720) is started: `nix-build -A dmd`

CC @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29443
