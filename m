From: "Neil Mayhew" <neil@neil.mayhew.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] inetutils: Add patch for Canadian TLD server
Date: Tue, 07 Mar 2017 04:21:32 +0000
Message-ID: <23583.patch.da1812af1d30@nixpkgs.nixlore.dev>
In-Reply-To: <23583@nixpkgs.nixlore.dev>
References: <23583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23583/commits/da1812af1d30ea06f7a80982f33e760f2b086975
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked from upstream (inetutils-1_9_4-31-g73e2811).

Could be a long time before a new inetutils release is made.
---
 pkgs/tools/networking/inetutils/default.nix   |  2 +
 .../whois-Update-Canadian-TLD-server.patch    | 43 +++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/tools/networking/inetutils/whois-Update-Canadian-TLD-server.patch

diff --git a/pkgs/tools/networking/inetutils/default.nix b/pkgs/tools/networking/inetutils/default.nix
index 9ca2eab20aba..3a6e9b625b87 100644
--- a/pkgs/tools/networking/inetutils/default.nix
+++ b/pkgs/tools/networking/inetutils/default.nix
@@ -8,6 +8,8 @@ stdenv.mkDerivation rec {
     sha256 = "05n65k4ixl85dc6rxc51b1b732gnmm8xnqi424dy9f1nz7ppb3xy";
   };
 
+  patches = [ ./whois-Update-Canadian-TLD-server.patch ];
+
   buildInputs = [ ncurses /* for `talk' */ perl /* for `whois' */ ];
 
   configureFlags = "--with-ncurses-include-dir=${ncurses.dev}/include";
diff --git a/pkgs/tools/networking/inetutils/whois-Update-Canadian-TLD-server.patch b/pkgs/tools/networking/inetutils/whois-Update-Canadian-TLD-server.patch
new file mode 100644
index 000000000000..881cfca18a6d
--- /dev/null
+++ b/pkgs/tools/networking/inetutils/whois-Update-Canadian-TLD-server.patch
@@ -0,0 +1,43 @@
+From 73e2811a0512556fd5359acc4387f46c79a9884a Mon Sep 17 00:00:00 2001
+From: Mats Erik Andersson <gnu@gisladisker.se>
+Date: Thu, 2 Mar 2017 15:38:38 +0100
+Subject: [PATCH] whois: Update Canadian TLD server.
+Content-Type: text/plain; charset=utf-8
+
+---
+ ChangeLog           | 8 ++++++++
+ whois/tld_serv_list | 2 +-
+ 2 files changed, 9 insertions(+), 1 deletion(-)
+
+diff --git a/ChangeLog b/ChangeLog
+index c632d86..6b2a36b 100644
+--- a/ChangeLog
++++ b/ChangeLog
+@@ -1,3 +1,11 @@
++2017-03-02  Mats Erik Andersson  <gnu@gisladisker.se>
++
++	whois: Update Canadian TLD server.
++	Old host name no longer exists.  Reported by Neil Mayhem:
++	http://lists.gnu.org/archive/html/bug-inetutils/2017-01/msg00000.html
++
++	* whois/tld_serv_list (.ca): New host 'whois.cira.ca'.
++
+ 2017-02-27  Mats Erik Andersson  <gnu@gisladisker.se>
+ 
+ 	telnetd: Portability of TTY termcap to Solaris systems.
+diff --git a/whois/tld_serv_list b/whois/tld_serv_list
+index 056efcf..91697b8 100644
+--- a/whois/tld_serv_list
++++ b/whois/tld_serv_list
+@@ -81,7 +81,7 @@
+ #.bw			# NIC? www.botsnet.bw
+ #.by	NONE		# NIC? http://unibel.by www.open.by
+ .bz	NONE		# http://www.psg.com/dns/bz/
+-.ca	whois.cdnnet.ca
++.ca	whois.cira.ca
+ .cc	whois.nic.cc
+ .cd	WEB http://www.nic.cd/database/cd/
+ #.cf	NONE		# NIC? http://www.socatel.intnet.cf
+-- 
+2.10.0
+
