From: "Michael Fellinger" <michael.fellinger@xing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homesick: use bundlerApp
Date: Tue, 30 Apr 2019 17:02:31 +0000
Message-ID: <60508.patch.1e2527761639@nixpkgs.nixlore.dev>
In-Reply-To: <60508@nixpkgs.nixlore.dev>
References: <60508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60508/commits/1e252776163944393f9ad32f10334c5f46e9b006
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/homesick/Gemfile.lock |  4 ++--
 pkgs/tools/misc/homesick/default.nix  | 15 +++++++--------
 pkgs/tools/misc/homesick/gemset.nix   |  8 ++++++--
 3 files changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/misc/homesick/Gemfile.lock b/pkgs/tools/misc/homesick/Gemfile.lock
index 42ab916db3e3..f8cc83ab0b96 100644
--- a/pkgs/tools/misc/homesick/Gemfile.lock
+++ b/pkgs/tools/misc/homesick/Gemfile.lock
@@ -3,7 +3,7 @@ GEM
   specs:
     homesick (1.1.6)
       thor (>= 0.14.0)
-    thor (0.20.0)
+    thor (0.20.3)
 
 PLATFORMS
   ruby
@@ -12,4 +12,4 @@ DEPENDENCIES
   homesick
 
 BUNDLED WITH
-   1.14.6
+   1.17.2
diff --git a/pkgs/tools/misc/homesick/default.nix b/pkgs/tools/misc/homesick/default.nix
index d35267fae27e..28aac6624550 100644
--- a/pkgs/tools/misc/homesick/default.nix
+++ b/pkgs/tools/misc/homesick/default.nix
@@ -1,13 +1,12 @@
-{ lib, bundlerEnv, git}:
-bundlerEnv {
-  name = "homesick-1.1.6";
-
+{ lib, bundlerApp, git}:
+bundlerApp {
+  pname = "homesick";
   gemdir = ./.;
+  exes = [ "homesick" ];
 
   # Cannot use `wrapProgram` because the the help is aware of the file name.
-  postInstall = ''
-    rm $out/bin/thor
-    sed 1a'ENV["PATH"] = "${git}/bin:#{ENV["PATH"] ? ":#{ENV["PATH"]}" : "" }"' -i $out/bin/homesick
+  postBuild = ''
+    sed 1a'ENV["PATH"] = [*ENV["PATH"], "${git}/bin"].join(":")' -i $out/bin/homesick
   '';
 
   meta = with lib; {
@@ -20,7 +19,7 @@ bundlerEnv {
       '';
     homepage = https://github.com/technicalpickles/homesick;
     license = licenses.mit;
-    maintainers = with maintainers; [ aaronschif ];
+    maintainers = with maintainers; [ aaronschif manveru ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/tools/misc/homesick/gemset.nix b/pkgs/tools/misc/homesick/gemset.nix
index f51448276802..a2bc9cb7bbb3 100644
--- a/pkgs/tools/misc/homesick/gemset.nix
+++ b/pkgs/tools/misc/homesick/gemset.nix
@@ -1,6 +1,8 @@
 {
   homesick = {
     dependencies = ["thor"];
+    groups = ["default"];
+    platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
       sha256 = "0lxvnp4ncbx0irlblfxbd1f8h4hl11hgmyiy35q79w137r3prxml";
@@ -9,11 +11,13 @@
     version = "1.1.6";
   };
   thor = {
+    groups = ["default"];
+    platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0nmqpyj642sk4g16nkbq6pj856adpv91lp4krwhqkh2iw63aszdl";
+      sha256 = "1yhrnp9x8qcy5vc7g438amd5j9sw83ih7c30dr6g6slgw9zj3g29";
       type = "gem";
     };
-    version = "0.20.0";
+    version = "0.20.3";
   };
 }
\ No newline at end of file
