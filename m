From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-credential-*: remove top-level expression
Date: Mon, 29 Dec 2025 02:05:54 +0000
Message-ID: <474939.patch.5f31b5c8c3ea@nixpkgs.nixlore.dev>
In-Reply-To: <474939@nixpkgs.nixlore.dev>
References: <474939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474939/commits/5f31b5c8c3ea7663f10fbe612ded8b38e623298c
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251229020554.pv039xRsVBBS5enO9oJQhCFP8OduNp-dWHW03rxgfDc@z>

---
 pkgs/by-name/gi/git-credential-aol/package.nix       | 11 +++++++++++
 .../git-credential-aol/default.nix                   | 11 -----------
 .../git-credential-gmail/default.nix                 | 11 -----------
 .../git-credential-outlook/default.nix               | 11 -----------
 .../git-credential-yahoo/default.nix                 | 11 -----------
 .../gi/git-credential-email/git-msgraph/default.nix  | 11 -----------
 .../git-credential-email/git-protonmail/default.nix  | 11 -----------
 pkgs/by-name/gi/git-credential-gmail/package.nix     | 11 +++++++++++
 pkgs/by-name/gi/git-credential-outlook/package.nix   | 11 +++++++++++
 pkgs/by-name/gi/git-credential-yahoo/package.nix     | 11 +++++++++++
 pkgs/by-name/gi/git-msgraph/package.nix              | 11 +++++++++++
 pkgs/by-name/gi/git-protonmail/package.nix           | 11 +++++++++++
 pkgs/top-level/all-packages.nix                      | 12 ------------
 13 files changed, 66 insertions(+), 78 deletions(-)
 create mode 100644 pkgs/by-name/gi/git-credential-aol/package.nix
 delete mode 100644 pkgs/by-name/gi/git-credential-email/git-credential-aol/default.nix
 delete mode 100644 pkgs/by-name/gi/git-credential-email/git-credential-gmail/default.nix
 delete mode 100644 pkgs/by-name/gi/git-credential-email/git-credential-outlook/default.nix
 delete mode 100644 pkgs/by-name/gi/git-credential-email/git-credential-yahoo/default.nix
 delete mode 100644 pkgs/by-name/gi/git-credential-email/git-msgraph/default.nix
 delete mode 100644 pkgs/by-name/gi/git-credential-email/git-protonmail/default.nix
 create mode 100644 pkgs/by-name/gi/git-credential-gmail/package.nix
 create mode 100644 pkgs/by-name/gi/git-credential-outlook/package.nix
 create mode 100644 pkgs/by-name/gi/git-credential-yahoo/package.nix
 create mode 100644 pkgs/by-name/gi/git-msgraph/package.nix
 create mode 100644 pkgs/by-name/gi/git-protonmail/package.nix

diff --git a/pkgs/by-name/gi/git-credential-aol/package.nix b/pkgs/by-name/gi/git-credential-aol/package.nix
new file mode 100644
index 000000000000..0484bf7a5d53
--- /dev/null
+++ b/pkgs/by-name/gi/git-credential-aol/package.nix
@@ -0,0 +1,11 @@
+{
+  lib,
+  callPackage,
+}:
+
+callPackage ../git-credential-email/package.nix {
+  pname = "git-credential-aol";
+  scripts = [ "git-credential-aol" ];
+  description = "Git credential helper for AOL accounts";
+  license = lib.licenses.asl20;
+}
diff --git a/pkgs/by-name/gi/git-credential-email/git-credential-aol/default.nix b/pkgs/by-name/gi/git-credential-email/git-credential-aol/default.nix
deleted file mode 100644
index 3a5409093f6b..000000000000
--- a/pkgs/by-name/gi/git-credential-email/git-credential-aol/default.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  lib,
-  callPackage,
-}:
-
-callPackage ../package.nix {
-  pname = "git-credential-aol";
-  scripts = [ "git-credential-aol" ];
-  description = "Git credential helper for AOL accounts";
-  license = lib.licenses.asl20;
-}
diff --git a/pkgs/by-name/gi/git-credential-email/git-credential-gmail/default.nix b/pkgs/by-name/gi/git-credential-email/git-credential-gmail/default.nix
deleted file mode 100644
index 1ceedb5bc7c6..000000000000
--- a/pkgs/by-name/gi/git-credential-email/git-credential-gmail/default.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  lib,
-  callPackage,
-}:
-
-callPackage ../package.nix {
-  pname = "git-credential-gmail";
-  scripts = [ "git-credential-gmail" ];
-  description = "Git credential helper for Gmail accounts";
-  license = lib.licenses.asl20;
-}
diff --git a/pkgs/by-name/gi/git-credential-email/git-credential-outlook/default.nix b/pkgs/by-name/gi/git-credential-email/git-credential-outlook/default.nix
deleted file mode 100644
index a73a1001a0e3..000000000000
--- a/pkgs/by-name/gi/git-credential-email/git-credential-outlook/default.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  lib,
-  callPackage,
-}:
-
-callPackage ../package.nix {
-  pname = "git-credential-outlook";
-  scripts = [ "git-credential-outlook" ];
-  description = "Git credential helper for Microsoft Outlook accounts";
-  license = lib.licenses.asl20;
-}
diff --git a/pkgs/by-name/gi/git-credential-email/git-credential-yahoo/default.nix b/pkgs/by-name/gi/git-credential-email/git-credential-yahoo/default.nix
deleted file mode 100644
index 038edad27a18..000000000000
--- a/pkgs/by-name/gi/git-credential-email/git-credential-yahoo/default.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  lib,
-  callPackage,
-}:
-
-callPackage ../package.nix {
-  pname = "git-credential-yahoo";
-  scripts = [ "git-credential-yahoo" ];
-  description = "Git credential helper for Yahoo accounts";
-  license = lib.licenses.asl20;
-}
diff --git a/pkgs/by-name/gi/git-credential-email/git-msgraph/default.nix b/pkgs/by-name/gi/git-credential-email/git-msgraph/default.nix
deleted file mode 100644
index 2de1cd6ee85b..000000000000
--- a/pkgs/by-name/gi/git-credential-email/git-msgraph/default.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  lib,
-  callPackage,
-}:
-
-callPackage ../package.nix {
-  pname = "git-msgraph";
-  scripts = [ "git-msgraph" ];
-  description = "Git helper to use Microsoft Graph API instead of SMTP to send emails";
-  license = lib.licenses.asl20;
-}
diff --git a/pkgs/by-name/gi/git-credential-email/git-protonmail/default.nix b/pkgs/by-name/gi/git-credential-email/git-protonmail/default.nix
deleted file mode 100644
index 0e2b53f496d1..000000000000
--- a/pkgs/by-name/gi/git-credential-email/git-protonmail/default.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  lib,
-  callPackage,
-}:
-
-callPackage ../package.nix {
-  pname = "git-protonmail";
-  scripts = [ "git-protonmail" ];
-  description = "Git helper to use ProtonMail API to send emails";
-  license = lib.licenses.gpl3Only;
-}
diff --git a/pkgs/by-name/gi/git-credential-gmail/package.nix b/pkgs/by-name/gi/git-credential-gmail/package.nix
new file mode 100644
index 000000000000..4288238d6774
--- /dev/null
+++ b/pkgs/by-name/gi/git-credential-gmail/package.nix
@@ -0,0 +1,11 @@
+{
+  lib,
+  callPackage,
+}:
+
+callPackage ../git-credential-email/package.nix {
+  pname = "git-credential-gmail";
+  scripts = [ "git-credential-gmail" ];
+  description = "Git credential helper for Gmail accounts";
+  license = lib.licenses.asl20;
+}
diff --git a/pkgs/by-name/gi/git-credential-outlook/package.nix b/pkgs/by-name/gi/git-credential-outlook/package.nix
new file mode 100644
index 000000000000..6b605625382a
--- /dev/null
+++ b/pkgs/by-name/gi/git-credential-outlook/package.nix
@@ -0,0 +1,11 @@
+{
+  lib,
+  callPackage,
+}:
+
+callPackage ../git-credential-email/package.nix {
+  pname = "git-credential-outlook";
+  scripts = [ "git-credential-outlook" ];
+  description = "Git credential helper for Microsoft Outlook accounts";
+  license = lib.licenses.asl20;
+}
diff --git a/pkgs/by-name/gi/git-credential-yahoo/package.nix b/pkgs/by-name/gi/git-credential-yahoo/package.nix
new file mode 100644
index 000000000000..e34adad0a1e4
--- /dev/null
+++ b/pkgs/by-name/gi/git-credential-yahoo/package.nix
@@ -0,0 +1,11 @@
+{
+  lib,
+  callPackage,
+}:
+
+callPackage ../git-credential-email/package.nix {
+  pname = "git-credential-yahoo";
+  scripts = [ "git-credential-yahoo" ];
+  description = "Git credential helper for Yahoo accounts";
+  license = lib.licenses.asl20;
+}
diff --git a/pkgs/by-name/gi/git-msgraph/package.nix b/pkgs/by-name/gi/git-msgraph/package.nix
new file mode 100644
index 000000000000..20ecd381e9a5
--- /dev/null
+++ b/pkgs/by-name/gi/git-msgraph/package.nix
@@ -0,0 +1,11 @@
+{
+  lib,
+  callPackage,
+}:
+
+callPackage ../git-credential-email/package.nix {
+  pname = "git-msgraph";
+  scripts = [ "git-msgraph" ];
+  description = "Git helper to use Microsoft Graph API instead of SMTP to send emails";
+  license = lib.licenses.asl20;
+}
diff --git a/pkgs/by-name/gi/git-protonmail/package.nix b/pkgs/by-name/gi/git-protonmail/package.nix
new file mode 100644
index 000000000000..7bb6b8fbe5ee
--- /dev/null
+++ b/pkgs/by-name/gi/git-protonmail/package.nix
@@ -0,0 +1,11 @@
+{
+  lib,
+  callPackage,
+}:
+
+callPackage ../git-credential-email/package.nix {
+  pname = "git-protonmail";
+  scripts = [ "git-protonmail" ];
+  description = "Git helper to use ProtonMail API to send emails";
+  license = lib.licenses.gpl3Only;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a81eb492ecac..122b569921df 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1208,18 +1208,6 @@ with pkgs;
 
   git-credential-manager = callPackage ../applications/version-management/git-credential-manager { };
 
-  git-credential-aol = callPackage ../by-name/gi/git-credential-email/git-credential-aol { };
-
-  git-credential-gmail = callPackage ../by-name/gi/git-credential-email/git-credential-gmail { };
-
-  git-credential-outlook = callPackage ../by-name/gi/git-credential-email/git-credential-outlook { };
-
-  git-credential-yahoo = callPackage ../by-name/gi/git-credential-email/git-credential-yahoo { };
-
-  git-msgraph = callPackage ../by-name/gi/git-credential-email/git-msgraph { };
-
-  git-protonmail = callPackage ../by-name/gi/git-credential-email/git-protonmail { };
-
   gitRepo = git-repo;
 
   merge-fmt = callPackage ../applications/version-management/merge-fmt {
