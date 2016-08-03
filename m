From: "cmfwyp" <cmfwyp@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos: set default for boot.tmpOnTmpfs to true
Date: Wed, 03 Aug 2016 23:49:54 +0000
Message-ID: <17494.patch.51980a104683@nixpkgs.nixlore.dev>
In-Reply-To: <17494@nixpkgs.nixlore.dev>
References: <17494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17494/commits/51980a1046830c599c45a9efa37c81701057e778
X-GitHub-Login: cmfwyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently uses the tmp.mount systemd unit. Mounting /tmp as a
tmpfs keeps /tmp clean on boot and diminishes disk usage, which in
turn can save power and increase lifetime of SSD devices.

It is the default behavior on Arch Linux, Fedora, and Ubuntu.

Since this is an incompatible change, an item was added to the
release notes for 17.03.
---
 nixos/doc/manual/release-notes/rl-1703.xml | 7 +++++++
 nixos/modules/system/boot/tmp.nix          | 4 ++--
 2 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-1703.xml b/nixos/doc/manual/release-notes/rl-1703.xml
index 2eda8a56b202..ec2d509da8a4 100644
--- a/nixos/doc/manual/release-notes/rl-1703.xml
+++ b/nixos/doc/manual/release-notes/rl-1703.xml
@@ -35,6 +35,13 @@ following incompatible changes:</para>
       Now you need to use versioned attributes, like <literal>gnome3</literal>.
     </para>
   </listitem>
+  <listitem>
+    <para>A tmpfs is now mounted on <filename>/tmp</filename> by default during
+    boot. This can be disabled by setting <literal>boot.tmpOnTmpfs</literal>
+    to <literal>false</literal>, which is desirable on systems with little
+    memory. Additionally, you may want to clean the contents of
+    <filename>/tmp</filename> before upgrading.</para>
+  </listitem>
 </itemizedlist>
 
 
diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
index 5bf5e2eb2ec5..c92f401be6d5 100644
--- a/nixos/modules/system/boot/tmp.nix
+++ b/nixos/modules/system/boot/tmp.nix
@@ -18,7 +18,7 @@ with lib;
 
     boot.tmpOnTmpfs = mkOption {
       type = types.bool;
-      default = false;
+      default = true;
       description = ''
          Whether to mount a tmpfs on <filename>/tmp</filename> during boot.
       '';
@@ -36,4 +36,4 @@ with lib;
 
   };
 
-}
\ No newline at end of file
+}
