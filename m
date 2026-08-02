From: "Ayush Thoren" <ayushthoren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.auto-accent-colour: fix gjs runtime path
Date: Sun, 02 Aug 2026 07:36:14 +0000
Message-ID: <548346.patch.bdf40f33249d@nixpkgs.nixlore.dev>
In-Reply-To: <548346@nixpkgs.nixlore.dev>
References: <548346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548346/commits/bdf40f33249d79ed8930242b8e97bf5d2e4c49d2
X-GitHub-Login: ayushthoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/extensionOverrides.nix  |  8 ++++++++
 .../auto-accent-colour_at_Wartybix.patch               | 10 ++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/desktops/gnome/extensions/extensionOverridesPatches/auto-accent-colour_at_Wartybix.patch

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index da0c2d70ffce..11fe385e620f 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -70,6 +70,14 @@ lib.trivial.pipe super [
     ];
   }))
 
+  (patchExtension "auto-accent-colour@Wartybix" (old: {
+    patches = [
+      (replaceVars ./extensionOverridesPatches/auto-accent-colour_at_Wartybix.patch {
+        inherit gjs;
+      })
+    ];
+  }))
+
   (patchExtension "caffeine@patapon.info" (old: {
     meta = old.meta // {
       maintainers = with lib.maintainers; [ eperuffo ];
diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/auto-accent-colour_at_Wartybix.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/auto-accent-colour_at_Wartybix.patch
new file mode 100644
index 000000000000..6eaaf444b6c4
--- /dev/null
+++ b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/auto-accent-colour_at_Wartybix.patch
@@ -0,0 +1,10 @@
+--- a/extension.js
++++ b/extension.js
+@@ -163,7 +163,7 @@ async function runColorThief(imagePath, extensionPath) {
+     try {
+         const resultStr = await execCommand(
+-            ['gjs', '-m', `${extensionPath}/color-thief/run-color-thief.js`, imagePath]
++            ['@gjs@/bin/gjs', '-m', `${extensionPath}/color-thief/run-color-thief.js`, imagePath]
+         )
+ 
+         const palette = resultStr.split(';')
