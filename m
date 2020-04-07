From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] notmuch: Remove split outputs and fix install targets
Date: Tue, 07 Apr 2020 14:04:00 +0000
Message-ID: <84610.patch.7d2a4ed21255@nixpkgs.nixlore.dev>
In-Reply-To: <84610@nixpkgs.nixlore.dev>
References: <84610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84610/commits/7d2a4ed212556d788cdd7b958da6e5f501c9c1e7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

splitted outputs don't work now from some reason, but it's not that
important as user who wishes not to have the documentation installed can
use the attribute `notmuch-lib`.
---
 .../networking/mailreaders/notmuch/default.nix             | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
index 8787dbdb58f2..6d47253cf451 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/default.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/default.nix
@@ -71,9 +71,6 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
   makeFlags = [ "V=1" ];
 
-
-  outputs = [ "out" "man" "info" ];
-
   preCheck = let
     test-database = fetchurl {
       url = "https://notmuchmail.org/releases/test-databases/database-v1.tar.xz";
@@ -89,7 +86,9 @@ stdenv.mkDerivation rec {
     gdb man emacs
   ];
 
-  installTargets = [ "install" "install-man" "install-info" ];
+  installTargets = [ "install" ]
+  ++ optionals (withDocs) [ "install-man" "install-info" ]
+  ;
 
   dontGzipMan = true; # already compressed
 
