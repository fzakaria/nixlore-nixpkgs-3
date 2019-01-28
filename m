From: "Piotr Halama" <ptrhlm0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh: fix for infinite recursion in VCS_INFO_detect_p4
Date: Mon, 28 Jan 2019 19:06:38 +0000
Message-ID: <54831.patch.40296f7c18bd@nixpkgs.nixlore.dev>
In-Reply-To: <54831@nixpkgs.nixlore.dev>
References: <54831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54831/commits/40296f7c18bd3fe96b50eccc50f8f175e2dc71ef
X-GitHub-Login: ptrhlm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes following error for grml-zsh users:
VCS_INFO_detect_p4:79: maximum nested function level reached; increase FUNCNEST?
---
 pkgs/shells/zsh/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/shells/zsh/default.nix b/pkgs/shells/zsh/default.nix
index 46d8375fb6bf..86f499b4b564 100644
--- a/pkgs/shells/zsh/default.nix
+++ b/pkgs/shells/zsh/default.nix
@@ -18,6 +18,15 @@ stdenv.mkDerivation {
     sha256 = "04ynid3ggvy6i5c26bk52mq6x5vyrdwgryid9hggmnb1nf8b41vq";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "vcs_info.patch";
+      url = "https://git.archlinux.org/svntogit/packages.git/plain/trunk/vcs_info.patch?h=packages/zsh&id=1b7537ff5343819b3110a76bbdd2a1bf9ef80c4a";
+      sha256 = "0rc63cdc0qzhmj2dp5jnmxgyl5c47w857s8379fq36z8g0bi3rwq";
+      excludes = [ "ChangeLog" ];
+    })
+  ];
+
   buildInputs = [ ncurses pcre ];
 
   configureFlags = [
