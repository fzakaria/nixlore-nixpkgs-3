From: "_1126" <mail@elfsechsundzwanzig.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mutt: added mailpath.patch.
Date: Wed, 02 Jul 2014 15:15:47 +0000
Message-ID: <3164.patch.61c200391a22@nixpkgs.nixlore.dev>
In-Reply-To: <3164@nixpkgs.nixlore.dev>
References: <3164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3164/commits/61c200391a225ebeabe147a70dbfb0c5bfda44b6
X-GitHub-Login: christianlask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/mailreaders/mutt/mailpath.patch       | 12 ++++++++++++
 1 file changed, 12 insertions(+)
 create mode 100644 pkgs/applications/networking/mailreaders/mutt/mailpath.patch

diff --git a/pkgs/applications/networking/mailreaders/mutt/mailpath.patch b/pkgs/applications/networking/mailreaders/mutt/mailpath.patch
new file mode 100644
index 000000000000..3fb9c7a5f7f9
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/mutt/mailpath.patch
@@ -0,0 +1,12 @@
+diff -r 8f62001989cc configure.ac
+--- a/configure.ac	Sat Feb 08 10:24:22 2014 -0800
++++ b/configure.ac	Wed Jul 02 12:34:40 2014 +0200
+@@ -473,6 +473,8 @@
+                                 mutt_cv_mailpath=/usr/spool/mail
+                         elif test -d /usr/mail; then
+                                 mutt_cv_mailpath=/usr/mail
++                        elif test -d /tmp; then
++                               mutt_cv_mailpath=/tmp
+                         fi])
+                 ])
+         if test "$mutt_cv_mailpath" = no; then
