From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clipse-x11: migrate override wrapper to by-name
Date: Fri, 18 Dec 2026 14:14:34 +0000
Message-ID: <604225.patch.40a2c6d81959@nixpkgs.nixlore.dev>
In-Reply-To: <604225@nixpkgs.nixlore.dev>
References: <604225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604225/commits/40a2c6d819590902f3e291ed5a95b1a657fdef7c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clipse-x11/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix        | 5 -----
 2 files changed, 7 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/cl/clipse-x11/package.nix

diff --git a/pkgs/by-name/cl/clipse-x11/package.nix b/pkgs/by-name/cl/clipse-x11/package.nix
new file mode 100644
index 000000000000..cc6b2c5f7a5e
--- /dev/null
+++ b/pkgs/by-name/cl/clipse-x11/package.nix
@@ -0,0 +1,7 @@
+{
+  clipse,
+}:
+clipse.override {
+  enableWayland = false;
+  enableX11 = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1794d8a4803..2ce36babc499 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9810,10 +9810,5 @@ with pkgs;
     releaseChannel = "unstable";
   };
 
-  clipse-x11 = callPackage ../by-name/cl/clipse/package.nix {
-    enableWayland = false;
-    enableX11 = true;
-  };
-
   feishin-web = feishin.override { webVersion = true; };
 }
