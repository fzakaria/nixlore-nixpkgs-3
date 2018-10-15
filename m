From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/manual: document WPA2 enterprise configuration when declaratively configuring wifi networks
Date: Mon, 15 Oct 2018 18:12:05 +0000
Message-ID: <48476.patch.e0b86ef96e1e@nixpkgs.nixlore.dev>
In-Reply-To: <48476@nixpkgs.nixlore.dev>
References: <48476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48476/commits/e0b86ef96e1e7f7618414d29216df5971c2c4047
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/configuration/wireless.xml | 31 +++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/nixos/doc/manual/configuration/wireless.xml b/nixos/doc/manual/configuration/wireless.xml
index 999447234ad1..3c3e17fceb9e 100644
--- a/nixos/doc/manual/configuration/wireless.xml
+++ b/nixos/doc/manual/configuration/wireless.xml
@@ -32,6 +32,37 @@
   wpa_supplicant.conf(5)).
  </para>
 
+ <para>
+  When using a network with
+  <link xlink:href="https://wiki.archlinux.org/index.php/Wireless_network_configuration#WPA2_Enterprise">WPA2 Enterprise</link>
+  for authentication, it's possible to configure it declaratively using the <literal>auth</literal> option:
+<programlisting>
+<xref linkend="opt-networking.wireless.networks" /> = {
+  wpa2-enterprise-net = {
+    auth = ''
+      key_mgmt=WPA-WAP
+      eap=PEAP
+      identity="user@example.com"
+      password="secret"
+    '';
+  };
+}
+</programlisting>
+  <emphasis>Note: please keep in mind that the configuration file will be written to a store path
+  which is world-readable!</emphasis>
+
+  To avoid leaking your cleartext-password, <literal>wpa_supplicant.conf</literal> allows to
+  specify a hashed password using a configuration like this: <literal>password=hash:{your-hashed-password}</literal>.
+  Such a password can be a NTLM password which can be generated with the following command:
+<programlisting>
+echo -n $YOURPASSWORD | iconv -t utf16le | openssl md4
+</programlisting>
+  <emphasis>Please keep in mind that an attacker is still able to connect to your network in case of a
+  compromised store. However the hash makes it harder to leak your cleartext password which is helpful
+  if the network uses credentials e.g. from an LDAP store, but the used MD4 doesn't provide true
+  security.</emphasis>
+ </para>
+
  <para>
   If you are using WPA2 the <command>wpa_passphrase</command> tool might be
   useful to generate the <literal>wpa_supplicant.conf</literal>.
