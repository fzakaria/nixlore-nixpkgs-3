From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] Remove RHEL 7 RC
Date: Sat, 17 Jan 2015 11:00:45 +0000
Message-ID: <5812.patch.872f8c0431ec@nixpkgs.nixlore.dev>
In-Reply-To: <5812@nixpkgs.nixlore.dev>
References: <5812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5812/commits/872f8c0431ec60696976ac3cbaedb29cdfbed0c0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It no longer exists on the RedHat FTP site.
---
 pkgs/build-support/vm/default.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 51d53f9216e1..782751e1157d 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -1117,18 +1117,6 @@ rec {
       packages = commonCentOSPackages;
     };
 
-    rhel7x86_64 = {
-      name = "rhel-7rc-x86_64";
-      fullName = "RHEL 7 rc (x86_64)";
-      packagesList = fetchurl {
-        url = http://ftp.redhat.com/redhat/rhel/rc/7/Server/x86_64/os/repodata/81f41fc6206a8477235dc7b5099ffe0867f71802415d66d6c0a213a41cae27c3-primary.xml.gz;
-        sha256 = "1hr7mqfa84x2q3b6cpa108cgfrq8zsghkdf7blipg13a4331zx41";
-      };
-      urlPrefix = http://ftp.redhat.com/redhat/rhel/rc/7/Server/x86_64/os ;
-      archs = ["noarch" "x86_64"];
-      packages = commonRHELPackages;
-    };
-
   };
 
 
