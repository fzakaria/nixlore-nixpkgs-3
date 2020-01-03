From: "Gwendolyn Quasebarth" <gwen@quasebarth.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos-install: add documentation for --channel, --no-channel-copy
Date: Fri, 03 Jan 2020 10:40:51 +0000
Message-ID: <76871.patch.6dca2312cec4@nixpkgs.nixlore.dev>
In-Reply-To: <76871@nixpkgs.nixlore.dev>
References: <76871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76871/commits/6dca2312cec4521c39f03124b51c6ad08f3c034b
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/man-nixos-install.xml | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/nixos/doc/manual/man-nixos-install.xml b/nixos/doc/manual/man-nixos-install.xml
index 93082f914bee..0752c397182f 100644
--- a/nixos/doc/manual/man-nixos-install.xml
+++ b/nixos/doc/manual/man-nixos-install.xml
@@ -55,6 +55,13 @@
      <replaceable>path</replaceable>
    </arg>
 
+   <arg>
+     <arg choice='plain'>
+       <option>--channel</option>
+     </arg>
+     <replaceable>channel</replaceable>
+   </arg>
+
    <arg>
     <arg choice='plain'>
      <option>--no-channel-copy</option>
@@ -126,6 +133,12 @@
       specified in <filename>/mnt/etc/nixos/configuration.nix</filename>.
      </para>
     </listitem>
+    <listitem>
+      <para>
+        It installs the current channel <quote>nixos</quote> in the target channel
+        profile (unless <option>--no-channel-copy</option> is specified).
+      </para>
+    </listitem>
     <listitem>
      <para>
       It installs the GRUB boot loader on the device specified in the option
@@ -202,6 +215,18 @@
      </para>
     </listitem>
    </varlistentry>
+   <varlistentry>
+     <term>
+       <option>--channel</option>
+     </term>
+     <listitem>
+       <para>
+         If this option is provided, do not copy the current
+         <quote>nixos</quote> channel to the target host. Instead, use the
+         specified derivation.
+       </para>
+     </listitem>
+   </varlistentry>
    <varlistentry>
     <term>
      <option>-I</option>
