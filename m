From: "David Izquierdo" <david@izquierdofernandez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] Docs: init section Docker Container in chapter Profiles
Date: Tue, 06 Nov 2018 12:10:32 +0000
Message-ID: <49821.patch.207bbdcb9147@nixpkgs.nixlore.dev>
In-Reply-To: <49821@nixpkgs.nixlore.dev>
References: <49821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49821/commits/207bbdcb91475e1179512aecb4d5694c3da09817
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/profiles.xml       |  1 +
 .../configuration/profiles/docker-container.xml   | 15 +++++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 nixos/doc/manual/configuration/profiles/docker-container.xml

diff --git a/nixos/doc/manual/configuration/profiles.xml b/nixos/doc/manual/configuration/profiles.xml
index 0e82ccbd61f7..b120a96e64c9 100644
--- a/nixos/doc/manual/configuration/profiles.xml
+++ b/nixos/doc/manual/configuration/profiles.xml
@@ -29,4 +29,5 @@
  <xi:include href="profiles/base.xml" />
  <xi:include href="profiles/clone-config.xml" />
  <xi:include href="profiles/demo.xml" />
+ <xi:include href="profiles/docker-container.xml" />
 </chapter>
diff --git a/nixos/doc/manual/configuration/profiles/docker-container.xml b/nixos/doc/manual/configuration/profiles/docker-container.xml
new file mode 100644
index 000000000000..35c0b5ef70b0
--- /dev/null
+++ b/nixos/doc/manual/configuration/profiles/docker-container.xml
@@ -0,0 +1,15 @@
+
+<section xmlns="http://docbook.org/ns/docbook"
+         xmlns:xlink="http://www.w3.org/1999/xlink"
+         xmlns:xi="http://www.w3.org/2001/XInclude"
+         version="5.0"
+         xml:id="sec-profile-docker-container">
+ <title>Docker Container</title>
+ <para>
+  This is the profile from which the Docker images are generated. It prepares a
+  working system by importing the <link linkend="sec-profile-minimal">Minimal</link> and
+  <link linkend="sec-profile-clone-config">Clone Config</link> profiles, and setting appropiate
+  configutation options that are useful inside a container context, like
+  <xref linkend="opt-boot.isContainer"/>.
+ </para>
+</section>
