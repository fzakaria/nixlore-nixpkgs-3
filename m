From: "Leon Schuermann" <leon.git@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos-installer: use --silent with nixos-enter
Date: Fri, 19 Jan 2018 17:48:31 +0000
Message-ID: <34058.patch.59e1275999e7@nixpkgs.nixlore.dev>
In-Reply-To: <34058@nixpkgs.nixlore.dev>
References: <34058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34058/commits/59e1275999e79767d135b0b81923e063b39dbcbf
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/tools/nixos-install.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
index 060bdfaad24a..81d148be726a 100644
--- a/nixos/modules/installer/tools/nixos-install.sh
+++ b/nixos/modules/installer/tools/nixos-install.sh
@@ -141,13 +141,13 @@ fi
 # Ask the user to set a root password, but only if the passwd command
 # exists (i.e. when mutable user accounts are enabled).
 if [[ -z $noRootPasswd ]] && [ -t 0 ]; then
-    if nixos-enter --root "$mountPoint" -c 'test -e /nix/var/nix/profiles/system/sw/bin/passwd'; then
+    if nixos-enter --silent --root "$mountPoint" -c 'test -e /nix/var/nix/profiles/system/sw/bin/passwd'; then
         echo 'setting root password...'
 
         # Ask the password until it succeeds or MAX_PASSWD_ATTEMPTS is reached
         for ATTEMPT in $(seq 1 $MAX_PASSWD_ATTEMPTS); do
           set +e
-          nixos-enter --root "$mountPoint" -c '/nix/var/nix/profiles/system/sw/bin/passwd' && break
+          nixos-enter --silent --root "$mountPoint" -c '/nix/var/nix/profiles/system/sw/bin/passwd' && break
           set -e
           if [ "$ATTEMPT" -lt "$MAX_PASSWD_ATTEMPTS" ]; then
             echo "Wrong password - Attempt $(("$ATTEMPT" + 1)) of $MAX_PASSWD_ATTEMPTS."
