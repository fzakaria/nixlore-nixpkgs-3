From: "Maarten Hoogendoorn" <maarten@moretea.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] Add minimal documentation about support state of a release.
Date: Tue, 24 Jan 2017 14:25:16 +0000
Message-ID: <22096.patch.41db16d64f7b@nixpkgs.nixlore.dev>
In-Reply-To: <22096@nixpkgs.nixlore.dev>
References: <22096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22096/commits/41db16d64f7bbf2dafb4f3a5f56a1cbae7ad8376
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/development/releases.xml | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/development/releases.xml b/nixos/doc/manual/development/releases.xml
index 01c3dbc22f16..26394545c8bd 100755
--- a/nixos/doc/manual/development/releases.xml
+++ b/nixos/doc/manual/development/releases.xml
@@ -99,7 +99,7 @@
       </listitem>
       <listitem>
         <para>
-          Use https://lwn.net/Vulnerabilities/ and 
+          Use https://lwn.net/Vulnerabilities/ and
           <link xlink:href="https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&amp;q=vulnerabilities&amp;type=Issues">triage vulnerabilities in an issue</link>.
         </para>
       </listitem>
@@ -188,6 +188,22 @@
       </listitem>
     </itemizedlist>
   </section>
+  <section xml:id="after-final-release-time">
+    <title>After the final release time</title>
+    <itemizedlist spacing="compact">
+      <listitem>
+        <para>
+          Mark the old stable as <literal>deprecated</literal> or <literal>unsupported</literal> by running
+          <literal>echo 'deprecated' &gt; .version-unsupported-state</literal>
+          in the root of the git repository.
+        </para>
+        <para>
+          Wether or not the old stable should be marked deprecated or unsupported depends on
+          which commitments the security team is willing to make.
+        </para>
+      </listitem>
+    </itemizedlist>
+  </section>
 </section>
 
 <section xml:id="release-schedule">
