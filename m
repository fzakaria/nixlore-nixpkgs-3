From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Revert "melpa-packages.json: remove "4clojure" to mitigate the effects of https://github.com/NixOS/nixpkgs/issues/12353"
Date: Wed, 13 Jan 2016 17:08:34 +0000
Message-ID: <12365.patch.3673ab779971@nixpkgs.nixlore.dev>
In-Reply-To: <12365@nixpkgs.nixlore.dev>
References: <12365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12365/commits/3673ab7799711c4cdb7331a99ce48b50a488893a
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 2f5e87a7bff1148df4cdb3494894f003046b6385.
---
 .../editors/emacs-modes/melpa-packages.json    | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.json b/pkgs/applications/editors/emacs-modes/melpa-packages.json
index 8717a5f126ad..b5b4aa4b7e1b 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-packages.json
+++ b/pkgs/applications/editors/emacs-modes/melpa-packages.json
@@ -2115,6 +2115,24 @@
             "web-server"
         ]
     },
+    "4clojure": {
+        "fetch": {
+            "tag": "fetchFromGitHub",
+            "owner": "joshuarh",
+            "repo": "4clojure.el",
+            "sha256": "1fybicg46fc5jjqv7g2d3dnj1x9n58m2fg9x6qxn9l8qlzk9yxkq",
+            "rev": "3cdfd356c24cd3518397d29ae833f56a4d20b4ca"
+        },
+        "recipe": {
+            "sha256": "1w9zxy6jwiln28cmdgkbbdfk3pdscqlfahrqi6lbgpjvkw9z44mb",
+            "commit": "2b3eb31c077fcaff94b74b757c1ce17650333943"
+        },
+        "version": "20131014.1707",
+        "deps": [
+            "json",
+            "request"
+        ]
+    },
     "mustard-theme": {
         "fetch": {
             "tag": "fetchFromGitHub",
