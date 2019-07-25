From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] calls: 0.0.1 -> 2019-10-09-unstable
Date: Thu, 25 Jul 2019 01:57:55 +0000
Message-ID: <65362.patch.301eb1a494c3@nixpkgs.nixlore.dev>
In-Reply-To: <65362@nixpkgs.nixlore.dev>
References: <65362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65362/commits/301eb1a494c318b5b22177743b00a959c115fbcb
X-GitHub-Login: craigem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/calls/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/calls/default.nix b/pkgs/applications/networking/calls/default.nix
index acb2a2e893c5..63caf836ad9e 100644
--- a/pkgs/applications/networking/calls/default.nix
+++ b/pkgs/applications/networking/calls/default.nix
@@ -6,7 +6,10 @@
 , libhandy
 , modemmanager
 , gtk3
+, gom
 , gsound
+, evolution-data-server
+, desktop-file-utils
 , libpeas
 , dbus
 , xorg
@@ -15,26 +18,29 @@
 }:
 
 stdenv.mkDerivation rec {
-  pname = "calls";
-  version = "0.0.1";
+  pname = "calls-unstable";
+  version = "2019-10-09";
 
   src = fetchFromGitLab {
     domain = "source.puri.sm";
     owner = "Librem5";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "0qjgajrq3kbml3zrwwzl23jbj6y62ccjakp667jq57jbs8af77pq";
+    rev = "4b4cfa04266ebbe2f3da5abd9624ea07aa159fea";
+    sha256 = "0qvnddjpkh6gsywzdi24lmjlbwi0q54m1xa6hiaf1ch1j7kcv8fr";
   };
 
   nativeBuildInputs = [
     meson
     ninja
     pkgconfig
+    desktop-file-utils
   ];
 
   buildInputs = [
     modemmanager
     libhandy
+    evolution-data-server
+    gom
     gsound
     gtk3
     libhandy
