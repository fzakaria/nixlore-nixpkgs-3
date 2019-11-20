From: "Kyle Copperfield" <kmcopper@danwin1210.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/ksm: add configurable zero pages
Date: Wed, 20 Nov 2019 17:22:00 +0000
Message-ID: <73823.patch.3f45518875c4@nixpkgs.nixlore.dev>
In-Reply-To: <73823@nixpkgs.nixlore.dev>
References: <73823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73823/commits/3f45518875c4fce419acbd7f7802bc9aa4b04cc5
X-GitHub-Login: kmcopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

adds an option to nix configuration that allows ksm zero pages to be
toggleable.
---
 nixos/modules/hardware/ksm.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/modules/hardware/ksm.nix b/nixos/modules/hardware/ksm.nix
index d815aa51db7b..ec7d37c62752 100644
--- a/nixos/modules/hardware/ksm.nix
+++ b/nixos/modules/hardware/ksm.nix
@@ -20,6 +20,17 @@ in {
         Setting it to <literal>null</literal> uses the kernel's default time.
       '';
     };
+    zero_pages = mkOption {
+      default = null;
+      type = types.nullOr (types.ints.between 0 1);
+      description = ''
+        ksm will merge kernel zero pages with ksm zero pages if this is set to <literal>1</literal>.
+	Only ksm zero pages are merged by default. Kernel zero pages are merged if this is enabled.
+	The default is <literal>0</literal>. This option is defined <literal>null</literal>.
+	Care should be taken enabling this setting as it can degrade performance in many scenarios.
+	Performance can be increased on architectures with colored zero pages.
+      '';
+    };
   };
 
   config = mkIf cfg.enable {
@@ -31,6 +42,8 @@ in {
       script = ''
         echo 1 > /sys/kernel/mm/ksm/run
         ${optionalString (cfg.sleep != null) ''echo ${toString cfg.sleep} > /sys/kernel/mm/ksm/sleep_millisecs''}
+        ${optionalString (cfg.zero_pages != null)
+	''echo ${toString cfg.zero_pages} > /sys/kernel/mm/ksm/use_zero_pages''}
       '';
     };
   };
