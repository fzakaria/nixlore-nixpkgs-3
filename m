From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] predictable interface names: release notes entry
Date: Sun, 22 Apr 2018 09:26:47 +0000
Message-ID: <39329.patch.219cbf5cdc11@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329/commits/219cbf5cdc118e94202cac9b2824dff770aee5bc
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for changed behavior when stateVersion >= 18.09
---
 nixos/doc/manual/release-notes/rl-1809.xml | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-1809.xml b/nixos/doc/manual/release-notes/rl-1809.xml
index d831f8514466..44ba9a3e80f8 100644
--- a/nixos/doc/manual/release-notes/rl-1809.xml
+++ b/nixos/doc/manual/release-notes/rl-1809.xml
@@ -200,6 +200,21 @@ $ nix-instantiate -E '(import &lt;nixpkgsunstable&gt; {}).gitFull'
       from your config without any issues.
     </para>
    </listitem>
+   <listitem>
+    <para>
+     The following changes apply if <literal>system.stateVersion</literal> is
+     changed to 18.09 or higher. For <literal>system.stateVersion = "18.03"</literal> or lower
+     the old behavior is preserved.
+    </para>
+    <itemizedlist>
+     <listitem>
+      <para>
+        If predictable interface names are enabled (<literal>networking.usePredictableInterfaceNames = true </literal>), interfaces are already renamed in Stage 1 (initrd).
+        <emphasis role="strong">This may break existing configurations that require networking in Stage 1 (initrd) to boot. In the worst case, your system may become unbootable.</emphasis> Before updating <literal>stateVersion</literal> to 18.09 or higher, make sure your configuration is not affected.
+      </para>
+     </listitem>
+    </itemizedlist>
+   </listitem>
   </itemizedlist>
  </section>
 
