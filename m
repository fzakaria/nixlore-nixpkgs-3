From: "Graham Bennett" <graham@grahambennett.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Clarify docs for whitelistedLicenses
Date: Sun, 27 Oct 2019 10:49:10 +0000
Message-ID: <72075.patch.83b17dd7502c@nixpkgs.nixlore.dev>
In-Reply-To: <72075@nixpkgs.nixlore.dev>
References: <72075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72075/commits/83b17dd7502c15c9668ef1a6512ae9f588847785
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

whitelistedLicenses only applies when an unfree license might otherwise
be denied (when allowUnfree is not enabled), whereas
blacklistedLicenses applies in all cases.  See
https://github.com/NixOS/nixpkgs/blob/076860e0340a5e4a909b9a710e186508b14d1c90/pkgs/stdenv/generic/check-meta.nix#L229.
---
 doc/configuration.xml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/doc/configuration.xml b/doc/configuration.xml
index a68ae739f52e..4a75b788afaf 100644
--- a/doc/configuration.xml
+++ b/doc/configuration.xml
@@ -170,6 +170,9 @@
 }
 </programlisting>
     </para>
+    <para>
+      Note that <literal>whitelistedLicenses</literal> only applies to unfree licenses when <literal>allowUnfree</literal> is not enabled, it is not a generic whitelist for all types of license.  <literal>blacklistedLicenses</literal> applies to all licenses.
+    </para>
    </listitem>
   </itemizedlist>
 
