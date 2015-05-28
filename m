From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] Revert "all-packages: warn when using deprecated attributes"
Date: Thu, 28 May 2015 18:02:16 +0000
Message-ID: <8043.patch.426156be251c@nixpkgs.nixlore.dev>
In-Reply-To: <8043@nixpkgs.nixlore.dev>
References: <8043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8043/commits/426156be251c45eb7b9ef0b73963599624f0e641
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c53018c9a17f878f37b390c0bb21845df81be868. This
causes problems for "nix-env -qa", so we'll have to come up with a
clean solution first.

Issue #9456.

(cherry picked from commit 3ea329c6aa7ef6ba34b5bd7114b3c8128ff6e487)
---
 pkgs/top-level/all-packages.nix | 22 +++++-----------------
 1 file changed, 5 insertions(+), 17 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ec25ec400a30..4b9a3265c6d7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15258,13 +15258,8 @@ let
 
   mg = callPackage ../applications/editors/mg { };
 
-}
-  ### Aliases to attributes converted to the dashed-style.
-  // lib.mapAttrs (name: builtins.trace
-    ( "Warning: using a deprecated attribute '${name}'."
-    + " CamelCase and under_scores are replaced by dashed-names"
-    + " to match the nix-env names better."))
-{ # warnings since 2015-09
+
+  # Attributes for backward compatibility.
   adobeReader = adobe-reader;
   arduino_core = arduino-core;  # added 2015-02-04
   asciidocFull = asciidoc-full;  # added 2014-06-22
@@ -15273,6 +15268,8 @@ let
   lttngTools = lttng-tools;  # added 2014-07-31
   lttngUst = lttng-ust;  # added 2014-07-31
   jquery_ui = jquery-ui;  # added 2014-09-07
+  youtubeDL = youtube-dl;  # added 2014-10-26
+  youtube-dl = pythonPackages.youtube-dl; # added 2015-06-07
   rdiff_backup = rdiff-backup;  # added 2014-11-23
   htmlTidy = html-tidy;  # added 2014-12-06
   libtidy = html-tidy;  # added 2014-12-21
@@ -15280,17 +15277,8 @@ let
   sqliteInteractive = sqlite-interactive;  # added 2014-12-06
   nfsUtils = nfs-utils;  # added 2014-12-06
   buildbotSlave = buildbot-slave;  # added 2014-12-09
-  rssglx = rss-glx; #added 2015-03-25
-
-}
-  ### Other attribute aliases for backward compatibility.
-  // lib.mapAttrs
-      (name: builtins.trace "Warning: using a deprecated attribute '${name}'.")
-{ # warnings since 2015-09
-  youtubeDL = youtube-dl;  # added 2014-10-26
-  youtube-dl = pythonPackages.youtube-dl; # added 2015-06-07
   cool-old-term = cool-retro-term; # added 2015-01-31
-
+  rssglx = rss-glx; #added 2015-03-25
   haskell-ng = haskell;                 # 2015-04-19
   haskellngPackages = haskellPackages;  # 2015-04-19
   inherit (haskell.compiler) jhc uhc;   # 2015-05-15
