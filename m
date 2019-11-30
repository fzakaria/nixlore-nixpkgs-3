From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_latest-libre: remove due lack of maintenance
Date: Sat, 30 Nov 2019 08:07:34 +0000
Message-ID: <74726.patch.354990562dff@nixpkgs.nixlore.dev>
In-Reply-To: <74726@nixpkgs.nixlore.dev>
References: <74726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74726/commits/354990562dff8b7ca509c1a4d953b72184433d25
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this package was added, I have seen it broken more often
than actually building. Therefore I conclude it has no users since
nobody cares enough to fix it. Since this kernel also regular
shows up in nix-review as a trouble maker I rather want to see it removed.
If somebody can provide convincing arguments on how to keep this package
up-to-date, we might add it again.
Otherwise there is still linux-libre, which is based on the stable kernel
and therefore breaks less often.
---
 pkgs/top-level/all-packages.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4d9ea22e1765..58b2842ed081 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16520,8 +16520,6 @@ in
   # GNU Linux-libre kernels
   linuxPackages-libre = recurseIntoAttrs (linuxPackagesFor linux-libre);
   linux-libre = callPackage ../os-specific/linux/kernel/linux-libre.nix {};
-  linuxPackages_latest-libre = recurseIntoAttrs (linuxPackagesFor linux_latest-libre);
-  linux_latest-libre = linux-libre.override { linux = linux_latest; };
 
   # A function to build a manually-configured kernel
   linuxManualConfig = makeOverridable (callPackage ../os-specific/linux/kernel/manual-config.nix {});
@@ -19930,7 +19928,7 @@ in
   };
 
   matchbox = callPackage ../applications/window-managers/matchbox { };
-  
+
   matrixcli = callPackage ../applications/networking/instant-messengers/matrixcli {
     inherit (python3Packages) buildPythonApplication buildPythonPackage
       pygobject3 pytestrunner requests responses pytest python-olm
