From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] [ci skip] Fixup white-/blacklisting examples to actually use real licenses
Date: Sun, 25 Jan 2015 12:49:48 +0000
Message-ID: <5953.patch.43c9bf32ce43@nixpkgs.nixlore.dev>
In-Reply-To: <5953@nixpkgs.nixlore.dev>
References: <5953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5953/commits/43c9bf32ce436088e4e08e4ed31761b7cf351e97
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/packageconfig.xml | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/packageconfig.xml b/doc/packageconfig.xml
index 2b4038bc24df..8426fc050e8b 100644
--- a/doc/packageconfig.xml
+++ b/doc/packageconfig.xml
@@ -43,7 +43,7 @@
                 Whenever unfree packages are not allowed, packages can still be
                 whitelisted by their license:
                 <programlisting>
-                    nixpkgs.config.whitelistedLicenses = [ licenseA licenseB ];
+                    nixpkgs.config.whitelistedLicenses = with stdenv.lib.licenses; [ amd wtfpl ];
                 </programlisting>
             </para>
         </listitem>
@@ -54,7 +54,7 @@
                 <literal>allowUnfree</literal> setting, you can also explicitely
                 deny installation of packages which have a certain license:
                 <programlisting>
-                    nixpkgs.config.blacklistedLicenses = [ licenseA licenseB ];
+                    nixpkgs.config.blacklistedLicenses = with stdenv.lib.licenses; [ agpl3 gpl3 ];
                 </programlisting>
             </para>
         </listitem>
