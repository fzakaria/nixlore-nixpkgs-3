From: "Ethan Glasser-Camp" <ethan@betacantrips.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/manual: reword file-systems
Date: Tue, 12 May 2020 17:00:29 +0000
Message-ID: <87684.patch.b683d09256ca@nixpkgs.nixlore.dev>
In-Reply-To: <87684@nixpkgs.nixlore.dev>
References: <87684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87684/commits/b683d09256ca1900818615f4c1ec847fdbd5fbca
X-GitHub-Login: glasserc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/file-systems.xml | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/configuration/file-systems.xml b/nixos/doc/manual/configuration/file-systems.xml
index 95d946365f3f..3ac02a975ebf 100644
--- a/nixos/doc/manual/configuration/file-systems.xml
+++ b/nixos/doc/manual/configuration/file-systems.xml
@@ -16,12 +16,17 @@
     fsType = "ext4";
   };
 </programlisting>
-  This will create the <filename>fstab</filename> entry and a
-  <command>systemd</command> unit file for the filesystem, as well as
-  automatically mount it, unless <literal>"noauto"</literal> is present in
-  <link linkend="opt-fileSystems._name__.options">options</link>.
+  This will create an entry in <filename>/etc/fstab</filename>, which will
+  generate a corresponding
+  <link xlink:href="https://www.freedesktop.org/software/systemd/man/systemd.mount.html">systemd.mount</link>
+  unit via
+  <link xlink:href="https://www.freedesktop.org/software/systemd/man/systemd-fstab-generator.html">systemd-fstab-generator</link>.
+  The filesystem will be mounted automatically unless
+  <literal>"noauto"</literal> is present in <link
+  linkend="opt-fileSystems._name__.options">options</link>.
   <literal>"noauto"</literal> filesystems can be mounted explicitly using
-  <command>systemctl</command> e.g. <command>systemctl start data.mount</command>.
+  <command>systemctl</command> e.g. <command>systemctl start
+  data.mount</command>.
   Mount points are created automatically if they don’t already exist. For
   <option><link linkend="opt-fileSystems._name__.device">device</link></option>,
   it’s best to use the topology-independent device aliases in
