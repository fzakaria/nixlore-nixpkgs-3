From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] update jack2 to version 1.9.10
Date: Fri, 06 Feb 2015 17:30:29 +0000
Message-ID: <6204.patch.1fb1ab1f94af@nixpkgs.nixlore.dev>
In-Reply-To: <6204@nixpkgs.nixlore.dev>
References: <6204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6204/commits/1fb1ab1f94aff1502c2363dc47f6cc6f24ab43b9
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/jackaudio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/jackaudio/default.nix b/pkgs/misc/jackaudio/default.nix
index 4f9f071094bc..9152e8a72021 100644
--- a/pkgs/misc/jackaudio/default.nix
+++ b/pkgs/misc/jackaudio/default.nix
@@ -6,13 +6,13 @@ assert firewireSupport -> ffado != null;
 
 stdenv.mkDerivation rec {
   name = "jack2-${version}";
-  version = "1.9.9.5";
+  version = "1.9.10";
 
   src = fetchurl {
     urls = [
-      https://dl.dropbox.com/u/28869550/jack-1.9.9.5.tar.bz2
+      https://github.com/jackaudio/jack2/archive/v1.9.10.tar.gz
     ];
-    sha256 = "1ggba69jsfg7dmjzlyqz58y2wa92lm3vwdy4r15bs7mvxb65mvv5";
+    sha256 = "03b0iiyk3ng3vh5s8gaqwn565vik7910p56mlbk512bw3dhbdwc8";
   };
 
   buildInputs =
