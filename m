From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib: move imap to deprecated.nix
Date: Fri, 05 May 2017 19:23:00 +0000
Message-ID: <25543.patch.54a81c88aaa5@nixpkgs.nixlore.dev>
In-Reply-To: <25543@nixpkgs.nixlore.dev>
References: <25543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25543/commits/54a81c88aaa524a4b5de26870f81074ea247451d
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/deprecated.nix | 8 ++++++++
 lib/lists.nix      | 9 ---------
 2 files changed, 8 insertions(+), 9 deletions(-)

diff --git a/lib/deprecated.nix b/lib/deprecated.nix
index 983e8d26892b..d4e78c39250c 100644
--- a/lib/deprecated.nix
+++ b/lib/deprecated.nix
@@ -423,4 +423,12 @@ rec {
       else if isInt x then "int"
       else "string";
 
+  /* deprecated:
+
+     For historical reasons, imap has an index starting at 1.
+
+     But for consistency with the rest of the library we want an index
+     starting at zero.
+  */
+  imap = imap1;
 }
diff --git a/lib/lists.nix b/lib/lists.nix
index 197455e191af..a04b1b278935 100644
--- a/lib/lists.nix
+++ b/lib/lists.nix
@@ -93,15 +93,6 @@ rec {
   */
   imap1 = f: list: genList (n: f (n + 1) (elemAt list n)) (length list);
 
-  /* deprecated:
-
-     For historical reasons, imap has an index starting at 1.
-
-     But for consistency with the rest of the library we want an index
-     starting at zero.
-  */
-  imap = imap1;
-
   /* Map and concatenate the result.
 
      Example:
