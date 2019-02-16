From: =?utf-8?q?Mateusz_Go=C5=82=C4=99biewski?= <mateusz@golebiewski.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc: Small updates about wireless configuration.
Date: Sat, 16 Feb 2019 20:54:32 +0000
Message-ID: <55918.patch.fc99d78b8f67@nixpkgs.nixlore.dev>
In-Reply-To: <55918@nixpkgs.nixlore.dev>
References: <55918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55918/commits/fc99d78b8f6753d7ba04fd6a6a9b21c3546c224a
X-GitHub-Login: matix2267
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Reference networking section from installation
* Add info about pskRaw option in networking.wireless.networks
---
 nixos/doc/manual/configuration/wireless.xml  | 21 ++++++++++++++++++--
 nixos/doc/manual/installation/installing.xml |  4 ++++
 2 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/configuration/wireless.xml b/nixos/doc/manual/configuration/wireless.xml
index 999447234ad1..e6b598c7561a 100644
--- a/nixos/doc/manual/configuration/wireless.xml
+++ b/nixos/doc/manual/configuration/wireless.xml
@@ -33,8 +33,25 @@
  </para>
 
  <para>
-  If you are using WPA2 the <command>wpa_passphrase</command> tool might be
-  useful to generate the <literal>wpa_supplicant.conf</literal>.
+  If you are using WPA2 you can generate pskRaw key using
+  <command>wpa_passphrase</command>:
+<screen>
+$ wpa_passphrase ESSID PSK
+network={
+        ssid="echelon"
+        #psk="abcdefgh"
+        psk=dca6d6ed41f4ab5a984c9f55f6f66d4efdc720ebf66959810f4329bb391c5435
+}
+</screen>
+<programlisting>
+<xref linkend="opt-networking.wireless.networks"/> = {
+  echelon = {
+    pskRaw = "dca6d6ed41f4ab5a984c9f55f6f66d4efdc720ebf66959810f4329bb391c5435";
+  };
+}
+</programlisting>
+  or you can use it to directly generate the
+  <literal>wpa_supplicant.conf</literal>:
 <screen>
 # wpa_passphrase ESSID PSK > /etc/wpa_supplicant.conf</screen>
   After you have edited the <literal>wpa_supplicant.conf</literal>, you need to
diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
index 8e94f946c5ee..f4f8d470f802 100644
--- a/nixos/doc/manual/installation/installing.xml
+++ b/nixos/doc/manual/installation/installing.xml
@@ -377,6 +377,10 @@
      option can be set to <literal>true</literal> to automatically add them to
      the grub menu.
     </para>
+    <para>
+     If you need to configure networking for your machine the configuration
+     options are described in <xref linkend="sec-networking"/>.
+    </para>
     <para>
      Another critical option is <option>fileSystems</option>, specifying the
      file systems that need to be mounted by NixOS. However, you typically
