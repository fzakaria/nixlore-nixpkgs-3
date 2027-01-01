From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] libpostalWithData: migrate override wrapper to by-name
Date: Fri, 01 Jan 2027 23:22:26 +0000
Message-ID: <610352.patch.5e439b3cf6f4@nixpkgs.nixlore.dev>
In-Reply-To: <610352@nixpkgs.nixlore.dev>
References: <610352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610352/commits/5e439b3cf6f4f32db3d3bace394a365add6f021e
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpostalWithData/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix               | 4 ----
 2 files changed, 7 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/li/libpostalWithData/package.nix

diff --git a/pkgs/by-name/li/libpostalWithData/package.nix b/pkgs/by-name/li/libpostalWithData/package.nix
new file mode 100644
index 000000000000..60b24aeabc35
--- /dev/null
+++ b/pkgs/by-name/li/libpostalWithData/package.nix
@@ -0,0 +1,7 @@
+{
+  libpostal,
+}:
+
+libpostal.override {
+  withData = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 399c3cb87b32..610860e88898 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9804,10 +9804,6 @@ with pkgs;
 
   yaziPlugins = recurseIntoAttrs (callPackage ../by-name/ya/yazi/plugins { });
 
-  libpostalWithData = callPackage ../by-name/li/libpostal/package.nix {
-    withData = true;
-  };
-
   gpac-unstable = callPackage ../by-name/gp/gpac/package.nix {
     releaseChannel = "unstable";
   };
