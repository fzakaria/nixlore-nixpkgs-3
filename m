From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] [ci skip] Add paragraph about Nix vs. NixOS
Date: Sun, 25 Jan 2015 12:49:47 +0000
Message-ID: <5953.patch.0278c6ea99c7@nixpkgs.nixlore.dev>
In-Reply-To: <5953@nixpkgs.nixlore.dev>
References: <5953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5953/commits/0278c6ea99c7255fec764233e7a98b59eec253f4
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/packageconfig.xml | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/doc/packageconfig.xml b/doc/packageconfig.xml
index aaeaff69f4ac..2b4038bc24df 100644
--- a/doc/packageconfig.xml
+++ b/doc/packageconfig.xml
@@ -60,4 +60,26 @@
         </listitem>
     </itemizedlist>
 
+    <para>
+        To apply the configuration to the package manager, you have to emit the
+        <programlisting>
+            nixpkgs.config
+        </programlisting>
+        part from the upper listings. So a configuration with
+        <programlisting>
+            {
+                allowUnfree = true;
+            }
+        </programlisting>
+        in
+        <programlisting>
+            ~/.nixpkgs/config.nix
+        </programlisting>
+        will prevent the Nix package manager from installing unfree licensed
+        packages.
+
+        The configuration as listed applies for NixOS.
+    </para>
+
+
 </chapter>
