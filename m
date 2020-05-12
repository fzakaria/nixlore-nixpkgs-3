From: "Ethan Glasser-Camp" <ethan@betacantrips.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/manual: document use of systemd to mount filesystems
Date: Tue, 12 May 2020 17:00:28 +0000
Message-ID: <87684.patch.a77102d719cc@nixpkgs.nixlore.dev>
In-Reply-To: <87684@nixpkgs.nixlore.dev>
References: <87684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87684/commits/a77102d719cc14d9f74482451feb3f4c62716336
X-GitHub-Login: glasserc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/file-systems.xml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/doc/manual/configuration/file-systems.xml b/nixos/doc/manual/configuration/file-systems.xml
index e4c03de71b72..95d946365f3f 100644
--- a/nixos/doc/manual/configuration/file-systems.xml
+++ b/nixos/doc/manual/configuration/file-systems.xml
@@ -16,6 +16,12 @@
     fsType = "ext4";
   };
 </programlisting>
+  This will create the <filename>fstab</filename> entry and a
+  <command>systemd</command> unit file for the filesystem, as well as
+  automatically mount it, unless <literal>"noauto"</literal> is present in
+  <link linkend="opt-fileSystems._name__.options">options</link>.
+  <literal>"noauto"</literal> filesystems can be mounted explicitly using
+  <command>systemctl</command> e.g. <command>systemctl start data.mount</command>.
   Mount points are created automatically if they don’t already exist. For
   <option><link linkend="opt-fileSystems._name__.device">device</link></option>,
   it’s best to use the topology-independent device aliases in
