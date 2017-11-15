From: "David Lebel" <lebel@lebel.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-udev-rules: use proper path for udev/rules.d
Date: Wed, 15 Nov 2017 15:57:20 +0000
Message-ID: <31705.patch.8eb1bef02454@nixpkgs.nixlore.dev>
In-Reply-To: <31705@nixpkgs.nixlore.dev>
References: <31705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31705/commits/8eb1bef02454b96d0602637dbde3a353bc1246dc
X-GitHub-Login: lebel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/android-udev-rules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/android-udev-rules/default.nix b/pkgs/os-specific/linux/android-udev-rules/default.nix
index ff32ca01a97f..9676ca69f649 100644
--- a/pkgs/os-specific/linux/android-udev-rules/default.nix
+++ b/pkgs/os-specific/linux/android-udev-rules/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   };
 
   installPhase = ''
-    install -D 51-android.rules $out/lib/udev/rules.d/51-android.rules
+    install -D 51-android.rules $out/etc/udev/rules.d/51-android.rules
   '';
 
   meta = with stdenv.lib; {
