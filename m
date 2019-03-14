From: "Stephen" <stephen@egroat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apmplanner2: fix build
Date: Thu, 14 Mar 2019 16:50:14 +0000
Message-ID: <57650.patch.08e4d7cf69e7@nixpkgs.nixlore.dev>
In-Reply-To: <57650@nixpkgs.nixlore.dev>
References: <57650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57650/commits/08e4d7cf69e7ed00c8359a3c5da1abf03f102b3b
X-GitHub-Login: stephengroat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see ArduPilot/apm_planner#1166
---
 pkgs/applications/science/robotics/apmplanner2/default.nix | 1 +
 pkgs/top-level/all-packages.nix                            | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/robotics/apmplanner2/default.nix b/pkgs/applications/science/robotics/apmplanner2/default.nix
index 2d579a803698..761766ffdf0d 100644
--- a/pkgs/applications/science/robotics/apmplanner2/default.nix
+++ b/pkgs/applications/science/robotics/apmplanner2/default.nix
@@ -5,6 +5,7 @@
 
 stdenv.mkDerivation rec {
   name = "apmplanner2-${version}";
+  # TODO revert Qt59 to Qt5 in pkgs/top-level/all-packages.nix on next release
   version = "2.0.26";
   src = fetchFromGitHub {
     owner = "ArduPilot";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 161450de4da1..7deb9bd84b1f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22259,7 +22259,7 @@ in
 
   ### SCIENCE/ROBOTICS
 
-  apmplanner2 = libsForQt5.callPackage ../applications/science/robotics/apmplanner2 { };
+  apmplanner2 = libsForQt59.callPackage ../applications/science/robotics/apmplanner2 { };
 
   ### MISC
 
