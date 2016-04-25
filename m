From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] crashplan: 4.6.0-r2 -> 4.6.0-r3
Date: Mon, 25 Apr 2016 16:15:02 +0000
Message-ID: <14977.patch.344f1c19aa9d@nixpkgs.nixlore.dev>
In-Reply-To: <14977@nixpkgs.nixlore.dev>
References: <14977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14977/commits/344f1c19aa9d606a327edbd07d1bd220b1afcc28
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/backup/crashplan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/backup/crashplan/default.nix b/pkgs/applications/backup/crashplan/default.nix
index b9566e9c535f..ef2a19c84515 100644
--- a/pkgs/applications/backup/crashplan/default.nix
+++ b/pkgs/applications/backup/crashplan/default.nix
@@ -2,14 +2,14 @@
 
 let
   version = "4.6.0";
-  rev = "2"; #tracks unversioned changes that occur on download.code42.com from time to time
+  rev = "3"; #tracks unversioned changes that occur on download.code42.com from time to time
 
 in stdenv.mkDerivation rec {
   name = "crashplan-${version}-r${rev}";
 
   crashPlanArchive = fetchurl {
     url = "https://download.code42.com/installs/linux/install/CrashPlan/CrashPlan_${version}_Linux.tgz";
-    sha256 = "13rmmdj048r8k4v7ig4i6pnvwyzc1vasfgksf070bx6ksklgbq47";
+    sha256 = "0crrx8gy132xcpjfah08qhsl8g2arx14p5mpypcihl9j6mldi6mz";
   };
 
   srcs = [ crashPlanArchive ];
