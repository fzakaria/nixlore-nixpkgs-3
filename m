From: "Leon Schuermann" <leon.git@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos-installer: fix shellcheck errors
Date: Fri, 19 Jan 2018 17:48:28 +0000
Message-ID: <34058.patch.0482f27cecb3@nixpkgs.nixlore.dev>
In-Reply-To: <34058@nixpkgs.nixlore.dev>
References: <34058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34058/commits/0482f27cecb33972df065a5855dc3e91b76e5c22
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/nixos-install.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
index 7229d7b063ee..af8d2469fe93 100644
--- a/nixos/modules/installer/tools/nixos-install.sh
+++ b/nixos/modules/installer/tools/nixos-install.sh
@@ -207,7 +207,7 @@ if [ -z "$noRootPasswd" ] && chroot $mountPoint [ -x /run/wrappers/bin/passwd ]
     for ATTEMPT in $(seq 1 $MAX_PASSWD_ATTEMPTS); do
       chroot $mountPoint /run/wrappers/bin/passwd && break
       if [ "$ATTEMPT" -lt "$MAX_PASSWD_ATTEMPTS" ]; then
-        echo "Wrong password - Attempt $(expr $ATTEMPT + 1) of $MAX_PASSWD_ATTEMPTS."
+        echo "Wrong password - Attempt $(("$ATTEMPT" + 1)) of $MAX_PASSWD_ATTEMPTS."
       else
         echo "Too many failed attempts, root won't have a password."
         echo "Note: You can set one manually by running \"chroot $mountPoint passwd\"."
