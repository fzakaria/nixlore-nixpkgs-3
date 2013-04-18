From: "Petr Rockai" <me@mornfall.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] Turn rpm -U / -e failures in buildRPM into failure-on-success.
Date: Thu, 18 Apr 2013 17:05:11 +0000
Message-ID: <470.patch.6f3d89327ee2@nixpkgs.nixlore.dev>
In-Reply-To: <470@nixpkgs.nixlore.dev>
References: <470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470/commits/6f3d89327ee2ef41e644364e1f69a9ee06d81aea
X-GitHub-Login: mornfall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/release/rpm-build.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/release/rpm-build.nix b/pkgs/build-support/release/rpm-build.nix
index 9a1c7eeee626..43353d0ff77f 100644
--- a/pkgs/build-support/release/rpm-build.nix
+++ b/pkgs/build-support/release/rpm-build.nix
@@ -30,12 +30,12 @@ vmTools.buildRPM (
       done
 
       echo "installing ''${rpms[*]}..."
-      rpm -Up ''${rpms[*]} --excludepath /nix/store
+      rpm -Up ''${rpms[*]} --excludepath /nix/store || touch $out/nix-support/failed
 
       eval "$postRPMInstall"
 
       echo "uninstalling ''${rpmNames[*]}..."
-      rpm -e ''${rpmNames[*]} --nodeps
+      rpm -e ''${rpmNames[*]} --nodeps || touch $out/nix-support/failed
 
       for i in $out/rpms/*/*.src.rpm; do
         echo "file srpm $i" >> $out/nix-support/hydra-build-products
