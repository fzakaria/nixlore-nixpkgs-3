From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dockerTools: document extraCommands
Date: Tue, 13 Aug 2019 00:00:48 +0000
Message-ID: <66543.patch.2e6a16f2bdd3@nixpkgs.nixlore.dev>
In-Reply-To: <66543@nixpkgs.nixlore.dev>
References: <66543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66543/commits/2e6a16f2bdd32d9efc444285c559d1eac18212cc
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/functions/dockertools.xml | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/doc/functions/dockertools.xml b/doc/functions/dockertools.xml
index 3e9281557d51..3e5b76756e2f 100644
--- a/doc/functions/dockertools.xml
+++ b/doc/functions/dockertools.xml
@@ -316,6 +316,19 @@ hello        latest   de2bf4786de6   About a minute ago   25.2MB
      </para>
     </listitem>
    </varlistentry>
+   <varlistentry>
+    <term>
+     <varname>extraCommands</varname> <emphasis>optional</emphasis>
+    </term>
+    <listitem>
+     <para>
+       Commands to run while building the final layer, without access
+       to most of the layer contents. Changes to this layer are "on top"
+       of all the other layers, so can create additional directories
+       and files.
+     </para>
+    </listitem>
+   </varlistentry>
   </variablelist>
 
   <section xml:id="dockerTools-buildLayeredImage-arg-contents">
