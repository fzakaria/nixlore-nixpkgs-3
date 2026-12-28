From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolphin-emu-primehack: add override workaround
Date: Mon, 28 Dec 2026 06:25:46 +0000
Message-ID: <608364.patch.bb7d810d455a@nixpkgs.nixlore.dev>
In-Reply-To: <608364@nixpkgs.nixlore.dev>
References: <608364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608364/commits/bb7d810d455a1cbf5a3b47a9d3b8e2ee71c90c28
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dolphin-emu-primehack/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/do/dolphin-emu-primehack/package.nix b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
index 9ac040b5fb6b..e6ad1ff553c7 100644
--- a/pkgs/by-name/do/dolphin-emu-primehack/package.nix
+++ b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
@@ -1,7 +1,11 @@
 {
   dolphin-emu,
-}:
+  ...
+}@args:
 
-dolphin-emu.override {
-  dolphinVariant = "primehack";
-}
+dolphin-emu.override (
+  {
+    dolphinVariant = "primehack";
+  }
+  // removeAttrs args [ "dolphin-emu" ]
+)
