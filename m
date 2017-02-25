From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Minor output fixes
Date: Sat, 25 Feb 2017 15:16:12 +0000
Message-ID: <23175.patch.39d13ea2cfb4@nixpkgs.nixlore.dev>
In-Reply-To: <23175@nixpkgs.nixlore.dev>
References: <23175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23175/commits/39d13ea2cfb4e7afdb8fc075801d86538c1f3a38
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires #23190
---
 nixos/modules/installer/tools/nixos-version.sh | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-version.sh b/nixos/modules/installer/tools/nixos-version.sh
index 75316e026848..e0f218a086b8 100644
--- a/nixos/modules/installer/tools/nixos-version.sh
+++ b/nixos/modules/installer/tools/nixos-version.sh
@@ -91,7 +91,7 @@ if [[ "$all" = "1" ]] || [[ "$id" = "1" ]]; then
   if [[ "$short" = "0" ]]; then
     printf "Distributor ID:\t"
   fi
-  echo $ID
+  echo $NAME
 fi
 
 if [[ "$all" = "1" ]] || [[ "$description" = "1" ]]; then
@@ -115,16 +115,14 @@ if [[ "$all" = "1" ]] || [[ "$revision" = "1" ]]; then
   fi
   # TODO: echo "@nixosRevision@"?
   # Revision comes from: VERSION="16.09.git.effc189 (Flounder)" -> effc189
-  echo $(echo $VERSION | awk '{print $1}' | rev | cut -d. -f1 | rev)
+  echo $(echo $VERSION_ID | rev | cut -d. -f1 | rev)
 fi
 
 if [[ "$all" = "1" ]] || [[ "$codename" = "1" ]]; then
   if [[ "$short" = "0" ]]; then
     printf "Codename:\t"
   fi
-
-  # Codename comes from: VERSION="16.09.git.effc189 (Flounder)" -> Flounder
-  echo $(echo $VERSION | awk '{print $2}' | tr -d \(\))
+  echo $(echo $VERSION_CODENAME)
 fi
 
 exit 0
