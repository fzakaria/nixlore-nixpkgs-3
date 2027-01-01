From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ikiwiki-full: migrate wrapper to by-name
Date: Fri, 01 Jan 2027 18:37:26 +0000
Message-ID: <610241.patch.8a0364013dc6@nixpkgs.nixlore.dev>
In-Reply-To: <610241@nixpkgs.nixlore.dev>
References: <610241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610241/commits/8a0364013dc65aeff81c552361702d19c393f739
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101183726.hwFEouAi_yrlOeEOebekr__5eJSZ25UyyjopfUqeoC4@z>

---
 pkgs/by-name/ik/ikiwiki-full/package.nix | 13 +++++++++++++
 pkgs/top-level/all-packages.nix          | 10 ----------
 2 files changed, 13 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/by-name/ik/ikiwiki-full/package.nix

diff --git a/pkgs/by-name/ik/ikiwiki-full/package.nix b/pkgs/by-name/ik/ikiwiki-full/package.nix
new file mode 100644
index 000000000000..f48d141c9ade
--- /dev/null
+++ b/pkgs/by-name/ik/ikiwiki-full/package.nix
@@ -0,0 +1,13 @@
+{
+  ikiwiki,
+}:
+
+ikiwiki.override {
+  bazaarSupport = false; # tests broken
+  cvsSupport = true;
+  docutilsSupport = true;
+  gitSupport = true;
+  mercurialSupport = true;
+  monotoneSupport = true;
+  subversionSupport = true;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09a0f2ef240d..ff871fd75d2a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7858,16 +7858,6 @@ with pkgs;
 
   sway-contrib = recurseIntoAttrs (callPackages ../applications/misc/sway-contrib { });
 
-  ikiwiki-full = ikiwiki.override {
-    bazaarSupport = false; # tests broken
-    cvsSupport = true;
-    docutilsSupport = true;
-    gitSupport = true;
-    mercurialSupport = true;
-    monotoneSupport = true;
-    subversionSupport = true;
-  };
-
   imagemagick_light = lowPrio (
     imagemagick.override {
       bzip2Support = false;
