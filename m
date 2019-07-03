From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] lsb-release: Quote the variables from /etc/os-release
Date: Wed, 03 Jul 2019 18:14:38 +0000
Message-ID: <64258.patch.ada8e0fb243e@nixpkgs.nixlore.dev>
In-Reply-To: <64258@nixpkgs.nixlore.dev>
References: <64258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64258/commits/ada8e0fb243e842dfa9f36a71a6d6c4f33a8f824
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a good idea as some variables could contain special
characters (e.g. "*"), especially on other operating systems.
---
 pkgs/os-specific/linux/lsb-release/lsb_release.sh | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/lsb-release/lsb_release.sh b/pkgs/os-specific/linux/lsb-release/lsb_release.sh
index e2bd83f68f8d..80ad33b7d8c1 100644
--- a/pkgs/os-specific/linux/lsb-release/lsb_release.sh
+++ b/pkgs/os-specific/linux/lsb-release/lsb_release.sh
@@ -112,26 +112,26 @@ if [[ "$all" = "1" ]] || [[ "$id" = "1" ]]; then
   if [[ "$short" = "0" ]]; then
     printf "Distributor ID:\t"
   fi
-  echo $NAME
+  echo "$NAME"
 fi
 
 if [[ "$all" = "1" ]] || [[ "$description" = "1" ]]; then
   if [[ "$short" = "0" ]]; then
     printf "Description:\t"
   fi
-  echo $PRETTY_NAME
+  echo "$PRETTY_NAME"
 fi
 
 if [[ "$all" = "1" ]] || [[ "$release" = "1" ]]; then
   if [[ "$short" = "0" ]]; then
     printf "Release:\t"
   fi
-  echo $VERSION_ID
+  echo "$VERSION_ID"
 fi
 
 if [[ "$all" = "1" ]] || [[ "$codename" = "1" ]]; then
   if [[ "$short" = "0" ]]; then
     printf "Codename:\t"
   fi
-  echo $VERSION_CODENAME
+  echo "$VERSION_CODENAME"
 fi
