From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libva: migrate override to by-name
Date: Sat, 28 Nov 2026 15:03:51 +0000
Message-ID: <594598.patch.8a75be672266@nixpkgs.nixlore.dev>
In-Reply-To: <594598@nixpkgs.nixlore.dev>
References: <594598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594598/commits/8a75be672266e70137c7f85f46b9b0fec2db1c51
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libva/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix   | 1 -
 2 files changed, 7 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/li/libva/package.nix

diff --git a/pkgs/by-name/li/libva/package.nix b/pkgs/by-name/li/libva/package.nix
new file mode 100644
index 000000000000..2a0e273ae95e
--- /dev/null
+++ b/pkgs/by-name/li/libva/package.nix
@@ -0,0 +1,7 @@
+{
+  libva-minimal,
+}:
+
+libva-minimal.override {
+  minimal = false;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 290ac44312c6..6ab46b9ee08b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5549,7 +5549,6 @@ with pkgs;
     }
   );
 
-  libva = libva-minimal.override { minimal = false; };
   libwpd = callPackage ../development/libraries/libwpd { };
 
   libwpd_08 = callPackage ../development/libraries/libwpd/0.8.nix { };
