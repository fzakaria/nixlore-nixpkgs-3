From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpac-unstable: migrate override wrapper to by-name
Date: Fri, 18 Dec 2026 16:04:07 +0000
Message-ID: <604269.patch.56adf3b449c5@nixpkgs.nixlore.dev>
In-Reply-To: <604269@nixpkgs.nixlore.dev>
References: <604269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604269/commits/56adf3b449c5c9b8cf1d3ca0ce1f78a010347bd8
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpac-unstable/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix           | 4 ----
 2 files changed, 7 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/gp/gpac-unstable/package.nix

diff --git a/pkgs/by-name/gp/gpac-unstable/package.nix b/pkgs/by-name/gp/gpac-unstable/package.nix
new file mode 100644
index 000000000000..463d69762e48
--- /dev/null
+++ b/pkgs/by-name/gp/gpac-unstable/package.nix
@@ -0,0 +1,7 @@
+{
+  gpac,
+}:
+
+gpac.override {
+  releaseChannel = "unstable";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 399c3cb87b32..504d4f204e0d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9808,10 +9808,6 @@ with pkgs;
     withData = true;
   };
 
-  gpac-unstable = callPackage ../by-name/gp/gpac/package.nix {
-    releaseChannel = "unstable";
-  };
-
   clipse-x11 = callPackage ../by-name/cl/clipse/package.nix {
     enableWayland = false;
     enableX11 = true;
