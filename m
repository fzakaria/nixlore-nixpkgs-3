From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.maintainers: maintainer is now a set
Date: Sun, 11 Feb 2018 12:55:08 +0000
Message-ID: <34842.patch.620c06e82f14@nixpkgs.nixlore.dev>
In-Reply-To: <34842@nixpkgs.nixlore.dev>
References: <34842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34842/commits/620c06e82f14ddd2ca6a3a3aacc0c2c8ce1bcd4f
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit allows values in lib.maintainers to be not only a string,
but also a set. This gives the possibility to obtain the GitHub handle
of maintainers by evaluation, and the possibility to add additional
means for contacting maintainers.

This is based on the suggestion made in
https://github.com/NixOS/nixpkgs/issues/18352#issuecomment-244905440.
---
 lib/maintainers.nix | 46 +++++++++++++++++++++++++++++++++++++++------
 1 file changed, 40 insertions(+), 6 deletions(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index b4ec6481f900..eeb563c5429e 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -1,12 +1,28 @@
-{ ...}:
-/* List of NixOS maintainers. The format is:
+{ lib }:
+
+with lib;
+
+/* List of NixOS maintainers. Two formats are possible. The first is:
 
     handle = "Real Name <address@example.org>";
 
-  where <handle> is preferred to be your GitHub username (so it's easy
+  where <handle> is assumed to be your GitHub username (so it's easy
   to ping a package @<handle>), and <Real Name> is your real name, not
-  a pseudonym. Please keep the list alphabetically sorted. */
-{
+  a pseudonym.
+
+  The second format is:
+
+    handle = {
+      name = "Real name";
+      email = "address@example.org";
+      github = "handle";
+    };
+
+  Please keep the list alphabetically sorted. */
+
+let
+  maintainers = {
+
   a1russell = "Adam Russell <adamlr6+pub@gmail.com>";
   aaronschif = "Aaron Schif <aaronschif@gmail.com>";
   abaldeau = "Andreas Baldeau <andreas@baldeau.net>";
@@ -782,4 +798,22 @@
   zraexy = "David Mell <zraexy@gmail.com>";
   zx2c4 = "Jason A. Donenfeld <Jason@zx2c4.com>";
   zzamboni = "Diego Zamboni <diego@zzamboni.org>";
-}
+};
+
+  createMaintainer = key: value:
+    let
+      struct = {
+        name = null;
+        email = null;
+        github = null;
+      };
+    in if isAttrs value then
+      (struct // value)
+    else
+      let
+        values = [ key ] ++ (splitString " <" (removeSuffix ">" value));
+        keys = [ "github" "name" "email" ];
+        attrs = listToAttrs (zipListsWith nameValuePair keys values);
+      in (struct // attrs);
+
+in mapAttrs createMaintainer maintainers
