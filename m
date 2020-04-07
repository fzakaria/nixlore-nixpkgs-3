From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] notmuch: improve callPackage invocations
Date: Tue, 07 Apr 2020 14:03:58 +0000
Message-ID: <84610.patch.ed0c8e3f49f6@nixpkgs.nixlore.dev>
In-Reply-To: <84610@nixpkgs.nixlore.dev>
References: <84610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84610/commits/ed0c8e3f49f6b860dc254a7e148ea19e4d9d54da
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add notmuch-lib and use it for neomutt.
---
 pkgs/top-level/all-packages.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1c28aeff7788..97f4ca31bccf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20763,7 +20763,9 @@ in
 
   neap = callPackage ../applications/misc/neap { };
 
-  neomutt = callPackage ../applications/networking/mailreaders/neomutt { };
+  neomutt = callPackage ../applications/networking/mailreaders/neomutt {
+    notmuch = notmuch-lib;
+  };
 
   natron = callPackage ../applications/video/natron { };
 
@@ -20991,21 +20993,23 @@ in
 
   notmuch = callPackage ../applications/networking/mailreaders/notmuch {
     gmime = gmime3;
-    pythonPackages = python3Packages;
   };
-  notmuch-emacs = callPackage ../applications/networking/mailreaders/notmuch {
-    withEmacs = true;
-    pythonPackages = python3Packages;
+  # Use this as a library for e.g neomutt
+  notmuch-lib = callPackage ../applications/networking/mailreaders/notmuch {
+    gmime = gmime3;
+    withDocs = false;
+    withRuby = false;
+    withEmacs = false;
   };
 
   notmuch-mutt = callPackage ../applications/networking/mailreaders/notmuch/mutt.nix { };
 
+  muchsync = callPackage ../applications/networking/mailreaders/notmuch/muchsync.nix { };
+
   notmuch-addrlookup = callPackage ../applications/networking/mailreaders/notmuch-addrlookup { };
 
   notejot = callPackage ../applications/misc/notejot { };
 
-  muchsync = callPackage ../applications/networking/mailreaders/notmuch/muchsync.nix { };
-
   nova-filters =  callPackage ../applications/audio/nova-filters { };
 
   nspluginwrapper = callPackage ../applications/networking/browsers/mozilla-plugins/nspluginwrapper {};
