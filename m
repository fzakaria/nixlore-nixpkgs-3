From: "Roland Freikamp" <rk@simple-is-better.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Document more acme-changes.
Date: Fri, 15 May 2020 22:31:47 +0000
Message-ID: <87911.patch.50361cce6399@nixpkgs.nixlore.dev>
In-Reply-To: <87911@nixpkgs.nixlore.dev>
References: <87911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87911/commits/50361cce6399ede243695a72964e24af3a045eaf
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add a note about account-rate-limits
- add a note about ec384-certificates as default
---
 nixos/doc/manual/release-notes/rl-2003.xml | 28 ++++++++++++++++++----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2003.xml b/nixos/doc/manual/release-notes/rl-2003.xml
index 393a9286ca4f..b9ee97f66948 100644
--- a/nixos/doc/manual/release-notes/rl-2003.xml
+++ b/nixos/doc/manual/release-notes/rl-2003.xml
@@ -1145,11 +1145,29 @@ systemd.services.nginx.serviceConfig.User = lib.mkForce "root";
      As well as this, the options <literal>security.acme.acceptTerms</literal> and either
      <literal>security.acme.email</literal> or <literal>security.acme.certs.&lt;name&gt;.email</literal>
      must be set in order to use the ACME module.
-     Certificates will be regenerated on activation, no account or certificate will be migrated from simp-le.
-     In particular private keys will not be preserved. However, the credentials for simp-le are preserved and
-     thus it is possible to roll back to previous versions without breaking certificate generation.
-     Note also that in contrary to simp-le a new private key is recreated at each renewal by default, which can
-     have consequences if you embed your public key in apps.
+    </para>
+    <para>Please note:
+     <itemizedlist>
+      <listitem><para>Certificates will be regenerated on activation, no account or certificate will be migrated from simp-le.
+        In particular private keys will not be preserved. However, the credentials for simp-le are preserved and
+        thus it is possible to roll back to previous versions without breaking certificate generation.
+        Note also that in contrary to simp-le a new private key is recreated at each renewal by default, which can
+        have consequences if you embed your public key in apps.
+       </para>
+       <para>
+        A separate Let's-Encyrpt-account is registered for each distinctive
+        <literal>security.acme.email</literal>/<literal>security.acme.certs.&lt;name&gt;.email</literal>.
+        If you have several certificates, this may trigger Let's-Encrypt account rate limits during the update
+        (currently max. 10 accounts each 3h). To prevent this, you can use the same email-address for all your
+        certificates.
+       </para>
+      </listitem>
+      <listitem><para>By default, now "ec384"-certificates are created instead of rsa-certificates.
+        You may want to change this by setting <literal>security.acme.certs.&lt;name&gt;.keyType</literal>
+        back to e.g. <literal>rsa4096</literal>, especially if you are using the certificate for a mailserver.
+       </para>
+      </listitem>         
+     </itemizedlist>
     </para>
    </listitem>
    <listitem>
