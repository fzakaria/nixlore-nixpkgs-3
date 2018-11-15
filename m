From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/installer: add missing system.extraDependencies
Date: Thu, 15 Nov 2018 09:58:25 +0000
Message-ID: <50392.patch.e34af1c3b0f7@nixpkgs.nixlore.dev>
In-Reply-To: <50392@nixpkgs.nixlore.dev>
References: <50392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50392/commits/e34af1c3b0f7359d1d2318f1392252b6a9e5db9b
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since 39a9b865b57a35911d5783ab245217f5f7098e64 the test VM
depends on some extra packages to build the system to be installed.
This broke the installer test as it tried to download/build these
packages in a sandbox.
---
 nixos/tests/installer.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 3f9fa0e6016c..ab16703994e6 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -244,6 +244,7 @@ let
                 shared-mime-info
                 texinfo
                 xorg.lndir
+                gtk3
 
                 # add curl so that rather than seeing the test attempt to download
                 # curl's tarball, we see what it's trying to download
