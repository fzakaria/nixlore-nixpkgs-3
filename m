From: "David Izquierdo" <david@izquierdofernandez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] Docs: init section Headless in chapter Profiles
Date: Tue, 06 Nov 2018 12:10:35 +0000
Message-ID: <49821.patch.670ee54a284a@nixpkgs.nixlore.dev>
In-Reply-To: <49821@nixpkgs.nixlore.dev>
References: <49821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49821/commits/670ee54a284aa553bfe7fee57bc17f05f948fefc
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/profiles.xml    |  1 +
 .../manual/configuration/profiles/headless.xml | 18 ++++++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 nixos/doc/manual/configuration/profiles/headless.xml

diff --git a/nixos/doc/manual/configuration/profiles.xml b/nixos/doc/manual/configuration/profiles.xml
index db73445ef027..bcca84321766 100644
--- a/nixos/doc/manual/configuration/profiles.xml
+++ b/nixos/doc/manual/configuration/profiles.xml
@@ -32,4 +32,5 @@
  <xi:include href="profiles/docker-container.xml" />
  <xi:include href="profiles/graphical.xml" />
  <xi:include href="profiles/hardened.xml" />
+ <xi:include href="profiles/headless.xml" />
 </chapter>
diff --git a/nixos/doc/manual/configuration/profiles/headless.xml b/nixos/doc/manual/configuration/profiles/headless.xml
new file mode 100644
index 000000000000..54dc61f236e0
--- /dev/null
+++ b/nixos/doc/manual/configuration/profiles/headless.xml
@@ -0,0 +1,18 @@
+
+<section xmlns="http://docbook.org/ns/docbook"
+         xmlns:xlink="http://www.w3.org/1999/xlink"
+         xmlns:xi="http://www.w3.org/2001/XInclude"
+         version="5.0"
+         xml:id="sec-profile-headless">
+ <title>Headless</title>
+ <para>
+  Common configuration for headless machines (e.g., Amazon EC2 instances).
+ </para>
+ <para>
+  Disables <link linkend="opt-sound.enable">sound</link>,
+  <link linkend="opt-boot.vesa">vesa</link>, serial consoles,
+  <link linkend="opt-systemd.enableEmergencyMode">emergency mode</link>,
+  <link linkend="opt-boot.loader.grub.splashImage">grub splash images</link> and
+  configures the kernel to reboot automatically on panic.
+ </para>
+</section>
