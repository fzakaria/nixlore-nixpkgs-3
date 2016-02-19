From: "Brian McKenna" <bmckenna@atlassian.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ue4: init at 4.10.2
Date: Fri, 19 Feb 2016 03:41:02 +0000
Message-ID: <13110.patch.392699a82d2c@nixpkgs.nixlore.dev>
In-Reply-To: <13110@nixpkgs.nixlore.dev>
References: <13110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13110/commits/392699a82d2c98fe4fa451364ec3b50d22ed5732
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds Unreal Engine 4 and has a wrapper to start the editor.

Sadly the application requires write access to a lot of paths. I have a
hack to do a symlink tree under $HOME and it works well, the UE4Editor
binary just needs to be not a symlink.
---
 pkgs/games/ue4/cdn-deps.nix              | 7028 ++++++++++++++++++++++
 pkgs/games/ue4/default.nix               |   82 +
 pkgs/games/ue4/generate-expr-from-cdn.sh |   37 +
 pkgs/top-level/all-packages.nix          |    2 +
 4 files changed, 7149 insertions(+)
 create mode 100644 pkgs/games/ue4/cdn-deps.nix
 create mode 100644 pkgs/games/ue4/default.nix
 create mode 100644 pkgs/games/ue4/generate-expr-from-cdn.sh

[nixlore: this patch is 479386 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/games/ue4/cdn-deps.nix b/pkgs/games/ue4/cdn-deps.nix
diff --git a/pkgs/games/ue4/default.nix b/pkgs/games/ue4/default.nix
diff --git a/pkgs/games/ue4/generate-expr-from-cdn.sh b/pkgs/games/ue4/generate-expr-from-cdn.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/392699a82d2c98fe4fa451364ec3b50d22ed5732.patch
