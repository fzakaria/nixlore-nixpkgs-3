From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] lsb_release.sh: Remove unnecessary exit and print LSB error to stderr
Date: Wed, 03 Jul 2019 18:14:36 +0000
Message-ID: <64258.patch.44c92787f0e9@nixpkgs.nixlore.dev>
In-Reply-To: <64258@nixpkgs.nixlore.dev>
References: <64258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64258/commits/44c92787f0e9be64bb0826e1c0c32c2eb76a9d35
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lsb-release/lsb_release.sh | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/lsb-release/lsb_release.sh b/pkgs/os-specific/linux/lsb-release/lsb_release.sh
index cff8e16468db..b3f3a10a83d3 100644
--- a/pkgs/os-specific/linux/lsb-release/lsb_release.sh
+++ b/pkgs/os-specific/linux/lsb-release/lsb_release.sh
@@ -93,7 +93,7 @@ done
 if [[ -e /etc/os-release ]]; then
   . /etc/os-release
 else
-  echo "/etc/os-release is not present. Aborting" >&2
+  echo "Error: /etc/os-release is not present, aborting." >&2
   exit 1
 fi
 
@@ -101,7 +101,7 @@ fi
 if [[ "$version" = "0" ]] && [[ "$id" = "0" ]] && \
    [[ "$description" = "0" ]] && [[ "$release" = "0" ]] && \
    [[ "$codename" = "0" ]] && [[ "$all" = "0" ]]; then
-  echo "No LSB modules are available."
+  echo "No LSB modules are available." >&2
   exit 0
 fi
 
@@ -109,7 +109,7 @@ fi
 # what the original lsb_release used.
 
 if [[ "$all" = "1" ]] || [[ "$version" = "1" ]]; then
-  echo "No LSB modules are available."
+  echo "No LSB modules are available." >&2
 fi
 
 if [[ "$all" = "1" ]] || [[ "$id" = "1" ]]; then
@@ -139,6 +139,3 @@ if [[ "$all" = "1" ]] || [[ "$codename" = "1" ]]; then
   fi
   echo $VERSION_CODENAME
 fi
-
-# Success
-exit 0
