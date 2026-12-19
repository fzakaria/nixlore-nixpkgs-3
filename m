From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-router-without-wifi: migrate override wrapper to by-name
Date: Sat, 19 Dec 2026 16:02:09 +0000
Message-ID: <604714.patch.e2f63b0221ad@nixpkgs.nixlore.dev>
In-Reply-To: <604714@nixpkgs.nixlore.dev>
References: <604714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604714/commits/e2f63b0221ad25fb38fee35373e320b37dc4ecb0
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-router-without-wifi/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix                       | 2 --
 2 files changed, 7 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/li/linux-router-without-wifi/package.nix

diff --git a/pkgs/by-name/li/linux-router-without-wifi/package.nix b/pkgs/by-name/li/linux-router-without-wifi/package.nix
new file mode 100644
index 000000000000..fa880c035629
--- /dev/null
+++ b/pkgs/by-name/li/linux-router-without-wifi/package.nix
@@ -0,0 +1,7 @@
+{
+  linux-router,
+}:
+
+linux-router.override {
+  useWifiDependencies = false;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 399c3cb87b32..9e8a9099dcb0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1000,8 +1000,6 @@ with pkgs;
 
   kanata-with-cmd = kanata.override { withCmd = true; };
 
-  linux-router-without-wifi = linux-router.override { useWifiDependencies = false; };
-
   mkosi-full = mkosi.override { withQemu = true; };
 
   openusd = python3Packages.openusd.override {
