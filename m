From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libcanberra-gtk3: migrate override wrapper to by-name
Date: Fri, 25 Dec 2026 18:39:02 +0000
Message-ID: <607334.patch.62c7dbf05e8f@nixpkgs.nixlore.dev>
In-Reply-To: <607334@nixpkgs.nixlore.dev>
References: <607334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607334/commits/62c7dbf05e8f54d316d43a9f4ff4a00724270011
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcanberra-gtk3/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix              | 4 ----
 2 files changed, 7 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/li/libcanberra-gtk3/package.nix

diff --git a/pkgs/by-name/li/libcanberra-gtk3/package.nix b/pkgs/by-name/li/libcanberra-gtk3/package.nix
new file mode 100644
index 000000000000..31ad3cb46834
--- /dev/null
+++ b/pkgs/by-name/li/libcanberra-gtk3/package.nix
@@ -0,0 +1,7 @@
+{
+  libcanberra,
+}:
+
+libcanberra.override {
+  gtkSupport = "gtk3";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2513ea78bce9..0627a831c279 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5381,10 +5381,6 @@ with pkgs;
 
   libcamera-qcam = callPackage ../by-name/li/libcamera/package.nix { withQcam = true; };
 
-  libcanberra-gtk3 = pkgs.libcanberra.override {
-    gtkSupport = "gtk3";
-  };
-
   libcanberra_kde =
     if (config.kde_runtime.libcanberraWithoutGTK or true) then
       pkgs.libcanberra
