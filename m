From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services.mailman: Give mailman a posix group
Date: Sun, 01 Mar 2020 22:17:17 +0000
Message-ID: <81468.patch.8a6c32abf570@nixpkgs.nixlore.dev>
In-Reply-To: <81468@nixpkgs.nixlore.dev>
References: <81468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81468/commits/8a6c32abf5703666f9423df123054d14f0e999d7
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This greatly simplifies things like permitting nginx to read
`/var/lib/mailman-web/static`, or non-root postfix to read
`/var/lib/mailman/data`
---
 nixos/modules/services/mail/mailman.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
index 43dc185cdd77..ebf481982526 100644
--- a/nixos/modules/services/mail/mailman.nix
+++ b/nixos/modules/services/mail/mailman.nix
@@ -183,7 +183,12 @@ in {
       (requirePostfixHash [ "config" "local_recipient_maps" ] "postfix_lmtp")
     ];
 
-    users.users.mailman = { description = "GNU Mailman"; isSystemUser = true; };
+    users.users.mailman = {
+      description = "GNU Mailman";
+      isSystemUser = true;
+      group = "mailman";
+    };
+    users.groups.mailman.members = [ "mailman" ];
 
     environment.etc."mailman.cfg".text = mailmanCfg;
 
@@ -241,8 +246,8 @@ in {
         mailmanCfg=$mailmanDir/mailman-hyperkitty.cfg
         mailmanWebCfg=$mailmanWebDir/settings_local.json
 
-        install -m 0700 -o mailman -g nogroup -d $mailmanDir
-        install -m 0700 -o ${cfg.webUser} -g nogroup -d $mailmanWebDir
+        install -m 0750 -o mailman -g mailman -d $mailmanDir
+        install -m 0750 -o ${cfg.webUser} -g mailman -d $mailmanWebDir
 
         if [ ! -e $mailmanWebCfg ]; then
             hyperkittyApiKey=$(tr -dc A-Za-z0-9 < /dev/urandom | head -c 64)
@@ -254,6 +259,7 @@ in {
                 --arg secret_key "$secretKey" \
                 >"$mailmanWebCfgTmp"
             chown ${cfg.webUser} "$mailmanWebCfgTmp"
+            chmod 0600 "$mailmanWebCfgTmp"
             mv -n "$mailmanWebCfgTmp" $mailmanWebCfg
         fi
 
@@ -261,6 +267,7 @@ in {
         mailmanCfgTmp=$(mktemp)
         sed "s/@API_KEY@/$hyperkittyApiKey/g" ${mailmanHyperkittyCfg} >"$mailmanCfgTmp"
         chown mailman "$mailmanCfgTmp"
+        chmod 0600 "$mailmanCfgTmp"
         mv "$mailmanCfgTmp" $mailmanCfg
       '';
       serviceConfig = {
