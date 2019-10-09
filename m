From: "pille" <pille+github@struction.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add documentation for booting ISO image via grub
Date: Wed, 09 Oct 2019 14:43:27 +0000
Message-ID: <70859.patch.066add120d5c@nixpkgs.nixlore.dev>
In-Reply-To: <70859@nixpkgs.nixlore.dev>
References: <70859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70859/commits/066add120d5ca4c59a12eeb6dfa26ee9592916ee
X-GitHub-Login: pille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../installation/installing-loopback.xml      | 25 +++++++++++++++++++
 nixos/doc/manual/installation/installing.xml  |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 nixos/doc/manual/installation/installing-loopback.xml

diff --git a/nixos/doc/manual/installation/installing-loopback.xml b/nixos/doc/manual/installation/installing-loopback.xml
new file mode 100644
index 000000000000..d50fcfc05ba6
--- /dev/null
+++ b/nixos/doc/manual/installation/installing-loopback.xml
@@ -0,0 +1,25 @@
+<section xmlns="http://docbook.org/ns/docbook"
+         xmlns:xlink="http://www.w3.org/1999/xlink"
+         xmlns:xi="http://www.w3.org/2001/XInclude"
+         version="5.0"
+         xml:id="sec-booting-iso-from-grub">
+ <title>Booting from ISO on disk via grub</title>
+
+ <para>
+  For systems without CD drive, the NixOS live CD can be booted directly via grub. 
+  Place the ISO image on your boot partition in a <literal>iso</literal> sub-directory, e.g. <literal>/boot/iso</literal>.
+  Source the <literal>autoiso.cfg</literal> from <literal>/docs</literal> of the <literal>grub</literal> package.
+  You can also get it from <link xlink:href="https://git.savannah.gnu.org/gitweb/?p=grub.git;a=blob_plain;f=docs/autoiso.cfg;hb=HEAD">https://git.savannah.gnu.org/gitweb/?p=grub.git;a=blob_plain;f=docs/autoiso.cfg;hb=HEAD</link>.
+  and it will be detected by https://github.com/rhboot/grub2/blob/master/docs/autoiso.cfg, when you source it in your <literal>grub.cfg</literal> or <literal>custom.cfg</literal>.
+
+<screen>
+<prompt>$ </prompt>cd /boot
+<prompt>$ </prompt>mkdir -p iso && cd iso
+<prompt>$ </prompt>wget https://releases.nixos.org/nixos/unstable/nixos-20.03pre196201.07d4df59626/nixos-graphical-20.03pre196201.07d4df59626-x86_64-linux.iso
+<prompt>$ </prompt>cd ../grub
+<prompt>$ </prompt>wget "https://git.savannah.gnu.org/gitweb/?p=grub.git;a=blob_plain;f=docs/autoiso.cfg;hb=HEAD"
+<prompt>$ </prompt>echo "source autoiso.cfg" >>custom.cfg
+</screen>
+
+ </para>
+</section>
diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
index f1e1568c0349..31663facb15f 100644
--- a/nixos/doc/manual/installation/installing.xml
+++ b/nixos/doc/manual/installation/installing.xml
@@ -554,6 +554,8 @@ Retype new UNIX password: ***</screen>
  <section xml:id="sec-installation-additional-notes">
   <title>Additional installation notes</title>
 
+  <xi:include href="installing-loopback.xml" />
+
   <xi:include href="installing-usb.xml" />
 
   <xi:include href="installing-pxe.xml" />
