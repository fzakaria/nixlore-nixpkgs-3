From: "Leon Schuermann" <leon.git@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos-installer: retry setting password on mismatch
Date: Fri, 19 Jan 2018 17:48:27 +0000
Message-ID: <34058.patch.9594d49de692@nixpkgs.nixlore.dev>
In-Reply-To: <34058@nixpkgs.nixlore.dev>
References: <34058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34058/commits/9594d49de692da32ac3be4c5be43b6ca9fe4abf7
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/nixos-install.sh | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
index f994d5b4bde1..7229d7b063ee 100644
--- a/nixos/modules/installer/tools/nixos-install.sh
+++ b/nixos/modules/installer/tools/nixos-install.sh
@@ -7,6 +7,9 @@
 #   * nix-env -p /nix/var/nix/profiles/system -i <nix-expr for the configuration>
 #   * install the boot loader
 
+# Maximum attempts for setting the root password
+MAX_PASSWD_ATTEMPTS=3
+
 # Ensure a consistent umask.
 umask 0022
 
@@ -199,7 +202,17 @@ chroot $mountPoint /nix/var/nix/profiles/system/activate
 # Ask the user to set a root password.
 if [ -z "$noRootPasswd" ] && chroot $mountPoint [ -x /run/wrappers/bin/passwd ] && [ -t 0 ]; then
     echo "setting root password..."
-    chroot $mountPoint /run/wrappers/bin/passwd
+
+    # Ask the password until it succeeds or MAX_PASSWD_ATTEMPTS is reached
+    for ATTEMPT in $(seq 1 $MAX_PASSWD_ATTEMPTS); do
+      chroot $mountPoint /run/wrappers/bin/passwd && break
+      if [ "$ATTEMPT" -lt "$MAX_PASSWD_ATTEMPTS" ]; then
+        echo "Wrong password - Attempt $(expr $ATTEMPT + 1) of $MAX_PASSWD_ATTEMPTS."
+      else
+        echo "Too many failed attempts, root won't have a password."
+        echo "Note: You can set one manually by running \"chroot $mountPoint passwd\"."
+      fi
+    done
 fi
 
 
