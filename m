From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] kde-frameworks-5.3: more missing dependencies
Date: Fri, 10 Oct 2014 14:10:31 +0000
Message-ID: <4459.patch.fbfc3765c843@nixpkgs.nixlore.dev>
In-Reply-To: <4459@nixpkgs.nixlore.dev>
References: <4459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4459/commits/fbfc3765c8432762fa31ece61b0d0b257247ca60
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/kde-frameworks/default.nix |  8 ++++++++
 .../libraries/kde-frameworks/kactivities/default.nix | 12 ++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/libraries/kde-frameworks/kactivities/default.nix

diff --git a/pkgs/development/libraries/kde-frameworks/default.nix b/pkgs/development/libraries/kde-frameworks/default.nix
index 65b610ff1796..4e67d7faa7da 100644
--- a/pkgs/development/libraries/kde-frameworks/default.nix
+++ b/pkgs/development/libraries/kde-frameworks/default.nix
@@ -20,12 +20,20 @@ callAutoCollection ./. {
         propagated = true;
       };
 
+      gif = { name = "giflib"; };
+
       kdoctools = { native = true; };
 
       # Removing the "kf5" prefix of the input names gives an extra "k"
       kattica = { name = "attica"; };
       kkio = { name = "kio"; };
+      kplasma = { name = "plasma-framework"; };
+      ksolid = { name = "solid"; };
       ksonnet = { name = "sonnet"; };
+      kthreadweaver = { name = "threadweaver"; };
+      kwebkit = { name = "kdewebkit"; };
+
+      libcap = { name = "libcap_progs"; native = true; userEnv = true; };
 
       openexr = { name = "ilmbase"; };
 
diff --git a/pkgs/development/libraries/kde-frameworks/kactivities/default.nix b/pkgs/development/libraries/kde-frameworks/kactivities/default.nix
new file mode 100644
index 000000000000..fd9f5101df8b
--- /dev/null
+++ b/pkgs/development/libraries/kde-frameworks/kactivities/default.nix
@@ -0,0 +1,12 @@
+{ autonix }:
+
+with autonix.package;
+
+{
+  manifestRules = [
+    (addInputs [
+      (input "boost")
+      (input "kcmutils")
+    ])
+  ];
+}
