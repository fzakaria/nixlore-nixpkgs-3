From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] notmuch: fix homepage and notmuch-mutt license
Date: Sun, 09 Apr 2017 18:24:28 +0000
Message-ID: <24777.patch.8626e8ce3a38@nixpkgs.nixlore.dev>
In-Reply-To: <24777@nixpkgs.nixlore.dev>
References: <24777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24777/commits/8626e8ce3a38ee18190c944f12c7fe1ddcfbb8d5
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

notmuch-mutt's license is GPLv3. might have been changed when it was upstreamed.
---
 pkgs/applications/networking/mailreaders/notmuch/default.nix | 1 +
 pkgs/applications/networking/mailreaders/notmuch/mutt.nix    | 4 ++--
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
index 212d366facb3..bdf34ee589f5 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/default.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/default.nix
@@ -99,6 +99,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Mail indexer";
+    homepage    = http://notmuchmmail.org/;
     license = stdenv.lib.licenses.gpl3;
     maintainers = with stdenv.lib.maintainers; [ chaoflow garbas ];
     platforms = stdenv.lib.platforms.unix;
diff --git a/pkgs/applications/networking/mailreaders/notmuch/mutt.nix b/pkgs/applications/networking/mailreaders/notmuch/mutt.nix
index 6d08ad724b27..7ef44bb54264 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/mutt.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/mutt.nix
@@ -38,8 +38,8 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     inherit version;
     description = "Mutt support for notmuch";
-    homepage    = http://notmuchmua.org/;
-    license     = with licenses; mit;
+    homepage    = http://notmuchmail.org/;
+    license = with licenses; gpl3;
     maintainers = with maintainers; [ peterhoeg ];
     platforms   = platforms.unix;
   };
