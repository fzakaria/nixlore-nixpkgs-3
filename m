From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] certbot-full: migrate wrapper to by-name
Date: Sun, 27 Dec 2026 17:38:36 +0000
Message-ID: <608143.patch.7447cb795849@nixpkgs.nixlore.dev>
In-Reply-To: <608143@nixpkgs.nixlore.dev>
References: <608143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608143/commits/7447cb7958499fad18c4e997b2b233181ac6958a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/certbot-full/package.nix | 16 ++++++++++++++++
 pkgs/top-level/all-packages.nix          | 13 -------------
 2 files changed, 16 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/by-name/ce/certbot-full/package.nix

diff --git a/pkgs/by-name/ce/certbot-full/package.nix b/pkgs/by-name/ce/certbot-full/package.nix
new file mode 100644
index 000000000000..0cc0e07401d5
--- /dev/null
+++ b/pkgs/by-name/ce/certbot-full/package.nix
@@ -0,0 +1,16 @@
+{
+  certbot,
+}:
+
+certbot.withPlugins (
+  cp: with cp; [
+    certbot-dns-cloudflare
+    certbot-dns-google
+    certbot-dns-inwx
+    certbot-dns-ovh
+    certbot-dns-rfc2136
+    certbot-dns-route53
+    certbot-dns-wedos
+    certbot-nginx
+  ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2513ea78bce9..98fa42bd7e53 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4903,19 +4903,6 @@ with pkgs;
   celt_0_7 = callPackage ../development/libraries/celt/0.7.nix { };
   celt_0_5_1 = callPackage ../development/libraries/celt/0.5.1.nix { };
 
-  certbot-full = certbot.withPlugins (
-    cp: with cp; [
-      certbot-dns-cloudflare
-      certbot-dns-google
-      certbot-dns-inwx
-      certbot-dns-ovh
-      certbot-dns-rfc2136
-      certbot-dns-route53
-      certbot-dns-wedos
-      certbot-nginx
-    ]
-  );
-
   clucene-core = clucene-core_2;
 
   inherit (cosmopolitan) cosmocc;
