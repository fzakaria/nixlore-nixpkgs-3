From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] amazon-init: run userdata as a script if it starts with #!
Date: Fri, 23 Aug 2019 13:53:30 +0000
Message-ID: <67345.patch.ddc4b27f1933@nixpkgs.nixlore.dev>
In-Reply-To: <67345@nixpkgs.nixlore.dev>
References: <67345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67345/commits/ddc4b27f19336d0b2220e6dc836276478fc91ec5
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/amazon-init.nix | 23 ++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/virtualisation/amazon-init.nix b/nixos/modules/virtualisation/amazon-init.nix
index 8032b2c6d7ca..72c07e652016 100644
--- a/nixos/modules/virtualisation/amazon-init.nix
+++ b/nixos/modules/virtualisation/amazon-init.nix
@@ -12,11 +12,26 @@ let
 
     userData=/etc/ec2-metadata/user-data
 
+    isScript() {
+        local fn="$1"
+        local fd
+        local magic
+        exec {fd}< "$fn"
+        read -r -n 2 -u "$fd" magic
+        exec {fd}<&-
+        if [[ "$magic" =~ \#! ]]; then return 0; else return 1; fi
+    }
+
     if [ -s "$userData" ]; then
-      # If the user-data looks like it could be a nix expression,
-      # copy it over. Also, look for a magic three-hash comment and set
-      # that as the channel.
-      if sed '/^\(#\|SSH_HOST_.*\)/d' < "$userData" | grep -q '\S'; then
+      if isScript "$userData"; then
+        # If the user-data is a script, run it.
+        echo "user data is a script; running"
+        chmod a+x "$userData"
+        exec "$userData"
+      elif sed '/^\(#\|SSH_HOST_.*\)/d' < "$userData" | grep -q '\S'; then
+        # If the user-data looks like it could be a nix expression,
+        # copy it over. Also, look for a magic three-hash comment and set
+        # that as the channel.
         channels="$(grep '^###' "$userData" | sed 's|###\s*||')"
         printf "%s" "$channels" | while read channel; do
           echo "writing channel: $channel"
