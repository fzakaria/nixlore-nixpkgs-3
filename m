From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] notmuch: set emacs off by default
Date: Tue, 07 Apr 2020 14:03:55 +0000
Message-ID: <84610.patch.b167ad859897@nixpkgs.nixlore.dev>
In-Reply-To: <84610@nixpkgs.nixlore.dev>
References: <84610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84610/commits/b167ad859897a39d2ac8019e46e0c8aed5eb121d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a build named notmuch-emacs which adds emacs support for users who
want it.
---
 .../networking/mailreaders/notmuch/default.nix       |  2 +-
 pkgs/top-level/all-packages.nix                      | 12 ++++++++----
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
index 4e31f2b99968..694d07d24556 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/default.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/default.nix
@@ -7,7 +7,7 @@
 , emacs
 , ruby
 , which, dtach, openssl, bash, gdb, man
-, withEmacs ? true
+, withEmacs ? false
 }:
 
 with stdenv.lib;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2e7d644b0524..1c28aeff7788 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20993,15 +20993,19 @@ in
     gmime = gmime3;
     pythonPackages = python3Packages;
   };
-
-  notejot = callPackage ../applications/misc/notejot { };
+  notmuch-emacs = callPackage ../applications/networking/mailreaders/notmuch {
+    withEmacs = true;
+    pythonPackages = python3Packages;
+  };
 
   notmuch-mutt = callPackage ../applications/networking/mailreaders/notmuch/mutt.nix { };
 
-  muchsync = callPackage ../applications/networking/mailreaders/notmuch/muchsync.nix { };
-
   notmuch-addrlookup = callPackage ../applications/networking/mailreaders/notmuch-addrlookup { };
 
+  notejot = callPackage ../applications/misc/notejot { };
+
+  muchsync = callPackage ../applications/networking/mailreaders/notmuch/muchsync.nix { };
+
   nova-filters =  callPackage ../applications/audio/nova-filters { };
 
   nspluginwrapper = callPackage ../applications/networking/browsers/mozilla-plugins/nspluginwrapper {};
