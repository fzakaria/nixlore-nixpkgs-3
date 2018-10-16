From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] kod: bump tcell (so it works with termite and others :))
Date: Tue, 16 Oct 2018 22:19:40 +0000
Message-ID: <48593.patch.9d04049e14d0@nixpkgs.nixlore.dev>
In-Reply-To: <48593@nixpkgs.nixlore.dev>
References: <48593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48593/commits/9d04049e14d064a6d48154170526b342fe711cb9
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/xi/kod/default.nix  |  2 ++
 pkgs/applications/editors/xi/kod/deps.nix     |  4 +--
 .../editors/xi/kod/tcell-bump.patch           | 27 +++++++++++++++++++
 3 files changed, 31 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/editors/xi/kod/tcell-bump.patch

diff --git a/pkgs/applications/editors/xi/kod/default.nix b/pkgs/applications/editors/xi/kod/default.nix
index e6362f18338a..7b762055a5e2 100644
--- a/pkgs/applications/editors/xi/kod/default.nix
+++ b/pkgs/applications/editors/xi/kod/default.nix
@@ -19,6 +19,8 @@ buildGoPackage rec {
 
   buildInputs = [ wrapXiFrontendHook ];
 
+  patches = [ ./tcell-bump.patch ];
+
   postInstall = "wrapXiFrontend $bin/bin/*";
 
   meta = with lib; {
diff --git a/pkgs/applications/editors/xi/kod/deps.nix b/pkgs/applications/editors/xi/kod/deps.nix
index 26ed4dbced8c..cf6ff25e6a2a 100644
--- a/pkgs/applications/editors/xi/kod/deps.nix
+++ b/pkgs/applications/editors/xi/kod/deps.nix
@@ -14,8 +14,8 @@
     fetch = {
       type = "git";
       url = "https://github.com/gdamore/tcell";
-      rev =  "061d51a604c546b48e92253cb65190d76cecf4c6";
-      sha256 = "0mwlncdhbz0fh4rly0sbrn30ms9vdvqv58dal3viv4alqfrij569";
+      rev =  "de7e78efa4a71b3f36c7154989c529dbdf9ae623";
+      sha256 = "1ly3gqkziw01cb7h64k0wc4myzfcsr9hl7xznxd8k2yqzqvmhljz";
     };
   }
   {
diff --git a/pkgs/applications/editors/xi/kod/tcell-bump.patch b/pkgs/applications/editors/xi/kod/tcell-bump.patch
new file mode 100644
index 000000000000..4bba2fa58c83
--- /dev/null
+++ b/pkgs/applications/editors/xi/kod/tcell-bump.patch
@@ -0,0 +1,27 @@
+From 6f2346527046bcfd9dfbf562255a879a6c643365 Mon Sep 17 00:00:00 2001
+From: Will Dietz <w@wdtz.org>
+Date: Tue, 16 Oct 2018 17:01:43 -0500
+Subject: [PATCH] tcell: v1.0.0 -> v1.1.0
+
+---
+ Gopkg.lock | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/Gopkg.lock b/Gopkg.lock
+index 1284da2..32d23e1 100644
+--- a/Gopkg.lock
++++ b/Gopkg.lock
+@@ -13,8 +13,8 @@
+     ".",
+     "terminfo"
+   ]
+-  revision = "061d51a604c546b48e92253cb65190d76cecf4c6"
+-  version = "v1.0.0"
++  revision = "de7e78efa4a71b3f36c7154989c529dbdf9ae623"
++  version = "v1.1.0"
+ 
+ [[projects]]
+   name = "github.com/lucasb-eyer/go-colorful"
+-- 
+2.19.1
+
