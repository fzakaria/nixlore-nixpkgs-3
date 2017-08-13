From: "Michael Peyton Jones" <michaelpj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Nixpkgs config: add release note for NIXPKGS_CONFIG -> <nixpkgs-config>
Date: Sun, 13 Aug 2017 16:14:50 +0000
Message-ID: <28240.patch.c4ff61dd261e@nixpkgs.nixlore.dev>
In-Reply-To: <28240@nixpkgs.nixlore.dev>
References: <28240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28240/commits/c4ff61dd261e96a65c7ef4c849b3b839709b0d2d
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1709.xml | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-1709.xml b/nixos/doc/manual/release-notes/rl-1709.xml
index a32f9963d1c5..8122a42892e4 100644
--- a/nixos/doc/manual/release-notes/rl-1709.xml
+++ b/nixos/doc/manual/release-notes/rl-1709.xml
@@ -154,6 +154,23 @@ rmdir /var/lib/ipfs/.ipfs
       variables as parameters.
     </para>
   </listitem>
+  <listitem>
+    <para>
+      The environment variable <varname>NIXPKGS_CONFIG</varname> is no longer 
+      used by Nixpkgs when determining its configuration, and so is no longer 
+      set by default in the NixOS environment.
+    </para>
+    <para>
+      The replacement in Nixpkgs is the Nix search path entry 
+      <literal>&lt;nixpkgs-config></literal>. This is now set by default in the
+      NixOS environment to be <filename>/etc/nix/nixpkgs-config.nix</filename>,
+      as <varname>NIXPKGS_CONFIG</varname> was.
+    </para>
+    <para>
+      Most users should not notice a difference, however, if you set 
+      <literal>nix.nixPath</literal> you may wish to include the new entry.
+    </para>
+  </listitem>
 </itemizedlist>
 
 <para>Other notable improvements:</para>
