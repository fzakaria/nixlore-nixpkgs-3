From: =?utf-8?q?Matija_=C5=A0uklje?= <matija@suklje.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] New package started, should not work yet.
Date: Sun, 06 Oct 2013 22:13:00 +0000
Message-ID: <1051.patch.f2000007b37f@nixpkgs.nixlore.dev>
In-Reply-To: <1051@nixpkgs.nixlore.dev>
References: <1051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1051/commits/f2000007b37fb7bbc3f008179ebb820a2dfb5f8b
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/office/eventlist/default.nix | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/applications/office/eventlist/default.nix

diff --git a/pkgs/applications/office/eventlist/default.nix b/pkgs/applications/office/eventlist/default.nix
new file mode 100644
index 000000000000..26b8fabb5490
--- /dev/null
+++ b/pkgs/applications/office/eventlist/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "eventlist-0.6.95";
+
+  src = fetchurl {
+    url = "http://kde-look.org/CONTENT/content-files/107779-plasmoid-eventlist-0.6.95.tar.bz2";
+    md5 = "67531c52806eee0a6cd911265f1eb9f5";
+  };
+
+  doCheck = true;
+
+  meta = {
+    description = "KDE Plasmoid to show events and todos on the desktop.";
+    longDescription = ''
+      This is a plasmoid to show the events and todos from Akonadi resources (KOrganizer, Birthdays etc.).
+      With a google resource also Google calendar items can be shown.
+      Also possible with a CalDAV resource.
+      A facebook resource is also available.
+
+      Incidences can be filtered, added, edited, deleted via context menu.
+    '';
+    homepage = http://kde-look.org/content/show.php/Eventlist?content=107779;
+    license = "GPLv3+";
+
+    platforms = stdenv.lib.platforms.all;
+  };
+}
